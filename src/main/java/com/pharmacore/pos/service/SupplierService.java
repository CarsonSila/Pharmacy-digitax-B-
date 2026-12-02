package com.pharmacore.pos.service;

import com.pharmacore.pos.dto.CreateSupplierInvoiceRequest;
import com.pharmacore.pos.dto.CreateSupplierRequest;
import com.pharmacore.pos.dto.SupplierInvoiceItemDto;
import com.pharmacore.pos.entity.Product;
import com.pharmacore.pos.entity.ProductBatch;
import com.pharmacore.pos.entity.Supplier;
import com.pharmacore.pos.entity.SupplierInvoice;
import com.pharmacore.pos.entity.SupplierInvoiceItem;
import com.pharmacore.pos.repository.ProductBatchRepository;
import com.pharmacore.pos.repository.ProductRepository;
import com.pharmacore.pos.repository.SupplierInvoiceRepository;
import com.pharmacore.pos.repository.SupplierRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Service
public class SupplierService {

    private static final Logger log = LoggerFactory.getLogger(SupplierService.class);

    private final SupplierRepository supplierRepository;
    private final SupplierInvoiceRepository supplierInvoiceRepository;
    private final ProductRepository productRepository;
    private final ProductBatchRepository productBatchRepository;

    public SupplierService(
            SupplierRepository supplierRepository,
            SupplierInvoiceRepository supplierInvoiceRepository,
            ProductRepository productRepository,
            ProductBatchRepository productBatchRepository) {
        this.supplierRepository = supplierRepository;
        this.supplierInvoiceRepository = supplierInvoiceRepository;
        this.productRepository = productRepository;
        this.productBatchRepository = productBatchRepository;
    }

    public List<Supplier> getAllSuppliers() {
        return supplierRepository.findByIsActiveTrueOrderByNameAsc();
    }

    public Supplier getSupplierById(Integer supplierId) {
        return supplierRepository.findById(supplierId)
                .orElseThrow(() -> new IllegalArgumentException("Supplier not found with ID: " + supplierId));
    }

    @Transactional
    public Supplier createSupplier(CreateSupplierRequest req) {
        if (req.getName() == null || req.getName().isBlank()) {
            throw new IllegalArgumentException("Supplier name is required.");
        }

        Supplier supplier = Supplier.builder()
                .name(req.getName().trim())
                .contactPerson(req.getContactPerson())
                .phone(req.getPhone())
                .email(req.getEmail())
                .kraPin(req.getKraPin())
                .address(req.getAddress())
                .paymentTerms(req.getPaymentTerms() != null ? req.getPaymentTerms() : "COD")
                .isActive(true)
                .build();

        Supplier saved = supplierRepository.save(supplier);
        log.info("Saved supplier: {} (ID: {})", saved.getName(), saved.getSupplierId());
        return saved;
    }

    public List<SupplierInvoice> getAllInvoices() {
        return supplierInvoiceRepository.findAllByOrderByCreatedAtDesc();
    }

    public SupplierInvoice getInvoiceById(Long invoiceId) {
        return supplierInvoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new IllegalArgumentException("Supplier Invoice not found with ID: " + invoiceId));
    }

    @Transactional
    public SupplierInvoice createSupplierInvoice(CreateSupplierInvoiceRequest req) {
        if (req.getSupplierId() == null) {
            throw new IllegalArgumentException("Supplier ID is required.");
        }
        if (req.getInvoiceNumber() == null || req.getInvoiceNumber().isBlank()) {
            throw new IllegalArgumentException("Invoice number is required.");
        }
        if (req.getItems() == null || req.getItems().isEmpty()) {
            throw new IllegalArgumentException("Invoice must contain at least one line item.");
        }

        Supplier supplier = supplierRepository.findById(req.getSupplierId())
                .orElseThrow(() -> new IllegalArgumentException("Supplier not found: " + req.getSupplierId()));

        LocalDate invDate = req.getInvoiceDate() != null ? req.getInvoiceDate() : LocalDate.now();

        BigDecimal computedSubtotalExclVat = BigDecimal.ZERO;
        BigDecimal computedDiscountTotal = BigDecimal.ZERO;
        BigDecimal computedVatTotal = BigDecimal.ZERO;
        BigDecimal computedTotalInclVat = BigDecimal.ZERO;
        List<SupplierInvoiceItem> items = new ArrayList<>();

        SupplierInvoice invoice = SupplierInvoice.builder()
                .supplier(supplier)
                .invoiceNumber(req.getInvoiceNumber().trim())
                .invoiceDate(invDate)
                .subtotalExclVat(BigDecimal.ZERO)
                .discountAmount(BigDecimal.ZERO)
                .vatAmount(BigDecimal.ZERO)
                .totalAmount(BigDecimal.ZERO)
                .paymentStatus(req.getPaymentStatus() != null && !req.getPaymentStatus().isBlank() ? req.getPaymentStatus() : "PAID")
                .receivedBy(req.getReceivedBy() != null ? req.getReceivedBy() : "System Admin")
                .notes(req.getNotes())
                .build();

        BigDecimal hundred = new BigDecimal("100");

        for (SupplierInvoiceItemDto itemDto : req.getItems()) {
            if (itemDto.getProductId() == null) {
                throw new IllegalArgumentException("Product ID is required for each line item.");
            }
            if (itemDto.getQuantityReceived() == null || itemDto.getQuantityReceived() <= 0) {
                throw new IllegalArgumentException("Quantity received must be greater than zero.");
            }

            Product product = productRepository.findById(itemDto.getProductId())
                    .orElseThrow(() -> new IllegalArgumentException("Product not found with ID: " + itemDto.getProductId()));

            int productPackSize = product.getPackSize() != null && product.getPackSize() > 0 ? product.getPackSize() : 1;
            int packSize = itemDto.getPackSize() != null && itemDto.getPackSize() > 0 ? itemDto.getPackSize() : productPackSize;
            int totalBaseUnits = itemDto.getQuantityReceived() * packSize;

            BigDecimal qtyBd = BigDecimal.valueOf(itemDto.getQuantityReceived());

            BigDecimal tradePrice = itemDto.getTradePrice() != null
                    ? itemDto.getTradePrice()
                    : (itemDto.getUnitCost() != null ? itemDto.getUnitCost() : (product.getCostPrice() != null ? product.getCostPrice() : BigDecimal.ZERO));
            if (tradePrice.compareTo(BigDecimal.ZERO) < 0) {
                throw new IllegalArgumentException("Trade price cannot be negative.");
            }

            BigDecimal discountPercent = itemDto.getDiscountPercent() != null ? itemDto.getDiscountPercent() : BigDecimal.ZERO;
            if (discountPercent.compareTo(BigDecimal.ZERO) < 0) discountPercent = BigDecimal.ZERO;
            if (discountPercent.compareTo(hundred) > 0) discountPercent = hundred;

            BigDecimal netUnitCost = itemDto.getUnitCost() != null && itemDto.getTradePrice() == null
                    ? itemDto.getUnitCost()
                    : tradePrice.multiply(hundred.subtract(discountPercent))
                            .divide(hundred, 2, RoundingMode.HALF_UP);

            BigDecimal grossLine = tradePrice.multiply(qtyBd).setScale(2, RoundingMode.HALF_UP);
            BigDecimal exclVat = itemDto.getExclVatAmount() != null
                    ? itemDto.getExclVatAmount().setScale(2, RoundingMode.HALF_UP)
                    : netUnitCost.multiply(qtyBd).setScale(2, RoundingMode.HALF_UP);
            BigDecimal lineDiscountAmt = grossLine.subtract(exclVat).max(BigDecimal.ZERO);

            BigDecimal defaultVatRate = (product.getTaxClassification() != null && product.getTaxClassification().getTaxRate() != null)
                    ? product.getTaxClassification().getTaxRate()
                    : BigDecimal.ZERO;
            BigDecimal vatRate = itemDto.getVatRate() != null ? itemDto.getVatRate() : defaultVatRate;
            if (vatRate.compareTo(BigDecimal.ZERO) < 0) vatRate = BigDecimal.ZERO;

            BigDecimal vatAmount = itemDto.getVatAmount() != null
                    ? itemDto.getVatAmount().setScale(2, RoundingMode.HALF_UP)
                    : exclVat.multiply(vatRate).divide(hundred, 2, RoundingMode.HALF_UP);

            BigDecimal lineTotalInclVat = exclVat.add(vatAmount).setScale(2, RoundingMode.HALF_UP);

            computedSubtotalExclVat = computedSubtotalExclVat.add(exclVat);
            computedDiscountTotal = computedDiscountTotal.add(lineDiscountAmt);
            computedVatTotal = computedVatTotal.add(vatAmount);
            computedTotalInclVat = computedTotalInclVat.add(lineTotalInclVat);

            String batchNumber = itemDto.getBatchNumber() != null && !itemDto.getBatchNumber().isBlank()
                    ? itemDto.getBatchNumber().trim()
                    : "GRN-" + System.currentTimeMillis();

            LocalDate expiryDate = itemDto.getExpiryDate() != null
                    ? itemDto.getExpiryDate()
                    : LocalDate.now().plusMonths(18);

            SupplierInvoiceItem invoiceItem = SupplierInvoiceItem.builder()
                    .supplierInvoice(invoice)
                    .product(product)
                    .batchNumber(batchNumber)
                    .manufacturingDate(itemDto.getManufacturingDate())
                    .expiryDate(expiryDate)
                    .quantityReceived(totalBaseUnits)
                    .packSize(packSize)
                    .tradePrice(tradePrice.setScale(2, RoundingMode.HALF_UP))
                    .discountPercent(discountPercent.setScale(2, RoundingMode.HALF_UP))
                    .unitCost(netUnitCost.setScale(2, RoundingMode.HALF_UP))
                    .exclVatAmount(exclVat)
                    .vatRate(vatRate.setScale(2, RoundingMode.HALF_UP))
                    .vatAmount(vatAmount)
                    .totalCost(lineTotalInclVat)
                    .build();

            items.add(invoiceItem);

            // Effective landed cost per received unit (incl. VAT) and per base piece
            BigDecimal effectiveUnitInclVat = itemDto.getQuantityReceived() > 0
                    ? lineTotalInclVat.divide(qtyBd, 2, RoundingMode.HALF_UP)
                    : BigDecimal.ZERO;
            BigDecimal pieceCost = totalBaseUnits > 0
                    ? lineTotalInclVat.divide(BigDecimal.valueOf(totalBaseUnits), 2, RoundingMode.HALF_UP)
                    : BigDecimal.ZERO;

            // AUTO-STOCK UPDATE: Add or augment ProductBatch
            List<ProductBatch> existingBatches = productBatchRepository.findByProductProductId(product.getProductId());
            ProductBatch matchedBatch = existingBatches.stream()
                    .filter(b -> b.getBatchNumber().equalsIgnoreCase(batchNumber))
                    .findFirst()
                    .orElse(null);

            if (matchedBatch != null) {
                matchedBatch.setQuantityAvailable(matchedBatch.getQuantityAvailable() + totalBaseUnits);
                if (pieceCost.compareTo(BigDecimal.ZERO) > 0) {
                    matchedBatch.setCostPrice(pieceCost);
                }
                matchedBatch.setExpiryDate(expiryDate);
                matchedBatch.setSupplierName(supplier.getName());
                productBatchRepository.save(matchedBatch);
                log.info("Augmented existing batch {} for product {} by {} units", batchNumber, product.getBrandName(), totalBaseUnits);
            } else {
                ProductBatch newBatch = ProductBatch.builder()
                        .product(product)
                        .batchNumber(batchNumber)
                        .manufacturingDate(itemDto.getManufacturingDate())
                        .expiryDate(expiryDate)
                        .costPrice(pieceCost.compareTo(BigDecimal.ZERO) > 0 ? pieceCost : (product.getPieceCostPrice() != null ? product.getPieceCostPrice() : BigDecimal.ZERO))
                        .quantityAvailable(totalBaseUnits)
                        .supplierName(supplier.getName())
                        .isQuarantined(false)
                        .build();
                productBatchRepository.save(newBatch);
                log.info("Created new batch {} for product {} with {} units", batchNumber, product.getBrandName(), totalBaseUnits);
            }

            // Update product's latest cost price (skip 100% free bonus items so cost isn't zeroed out)
            if (effectiveUnitInclVat.compareTo(BigDecimal.ZERO) > 0) {
                if (packSize == productPackSize) {
                    product.setCostPrice(effectiveUnitInclVat);
                    product.setPieceCostPrice(pieceCost);
                } else {
                    // Received as individual pieces (packSize == 1) for a multi-pack product
                    product.setPieceCostPrice(pieceCost);
                    product.setCostPrice(pieceCost.multiply(BigDecimal.valueOf(productPackSize)).setScale(2, RoundingMode.HALF_UP));
                }
                productRepository.save(product);
            }
        }

        invoice.setSubtotalExclVat(computedSubtotalExclVat.setScale(2, RoundingMode.HALF_UP));
        invoice.setDiscountAmount(computedDiscountTotal.setScale(2, RoundingMode.HALF_UP));
        invoice.setVatAmount(computedVatTotal.setScale(2, RoundingMode.HALF_UP));
        invoice.setTotalAmount(req.getTotalAmount() != null && req.getTotalAmount().compareTo(BigDecimal.ZERO) > 0
                ? req.getTotalAmount().setScale(2, RoundingMode.HALF_UP)
                : computedTotalInclVat.setScale(2, RoundingMode.HALF_UP));
        invoice.setItems(items);

        SupplierInvoice saved = supplierInvoiceRepository.save(invoice);
        log.info("Saved supplier invoice: #{} from {} with {} items, exclVAT: KES {}, VAT: KES {}, total: KES {}",
                saved.getInvoiceNumber(), supplier.getName(), items.size(),
                saved.getSubtotalExclVat(), saved.getVatAmount(), saved.getTotalAmount());
        return saved;
    }
}

