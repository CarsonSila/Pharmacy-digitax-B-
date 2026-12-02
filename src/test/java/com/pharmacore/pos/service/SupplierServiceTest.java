package com.pharmacore.pos.service;

import com.pharmacore.pos.dto.CreateSupplierInvoiceRequest;
import com.pharmacore.pos.dto.SupplierInvoiceItemDto;
import com.pharmacore.pos.entity.Product;
import com.pharmacore.pos.entity.ProductBatch;
import com.pharmacore.pos.entity.Supplier;
import com.pharmacore.pos.entity.SupplierInvoice;
import com.pharmacore.pos.entity.TaxClassification;
import com.pharmacore.pos.repository.ProductBatchRepository;
import com.pharmacore.pos.repository.ProductRepository;
import com.pharmacore.pos.repository.SupplierInvoiceRepository;
import com.pharmacore.pos.repository.SupplierRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class SupplierServiceTest {

    @Mock
    private SupplierRepository supplierRepository;
    @Mock
    private SupplierInvoiceRepository supplierInvoiceRepository;
    @Mock
    private ProductRepository productRepository;
    @Mock
    private ProductBatchRepository productBatchRepository;

    @InjectMocks
    private SupplierService supplierService;

    @Test
    void createSupplierInvoice_computesDiscountsVatPackStockAndPreservesCostOnBonusLine() {
        Supplier supplier = Supplier.builder()
                .supplierId(4)
                .name("Harley's Limited")
                .kraPin("P000626483G")
                .build();

        TaxClassification exemptTax = TaxClassification.builder()
                .taxClassId(1)
                .classCode("EXEMPT")
                .taxRate(BigDecimal.ZERO)
                .build();

        TaxClassification vat16Tax = TaxClassification.builder()
                .taxClassId(3)
                .classCode("VAT_16")
                .taxRate(new BigDecimal("16.00"))
                .build();

        Product syrup = Product.builder()
                .productId(10)
                .brandName("Acetyl Cough Syrup")
                .packSize(1)
                .costPrice(new BigDecimal("181.00"))
                .pieceCostPrice(new BigDecimal("181.00"))
                .taxClassification(exemptTax)
                .build();

        Product tablets = Product.builder()
                .productId(20)
                .brandName("Glucophage Tabs 60s")
                .packSize(60)
                .costPrice(new BigDecimal("500.00"))
                .pieceCostPrice(new BigDecimal("8.33"))
                .taxClassification(vat16Tax)
                .build();

        when(supplierRepository.findById(4)).thenReturn(Optional.of(supplier));
        when(productRepository.findById(10)).thenReturn(Optional.of(syrup));
        when(productRepository.findById(20)).thenReturn(Optional.of(tablets));
        when(productBatchRepository.findByProductProductId(any())).thenReturn(List.of());
        when(supplierInvoiceRepository.save(any(SupplierInvoice.class))).thenAnswer(inv -> inv.getArgument(0));

        // Line 1: 10 bottles @ 181.00, 10% discount, 0% VAT -> Excl 1629.00, Disc 181.00, VAT 0.00
        SupplierInvoiceItemDto discountedLine = SupplierInvoiceItemDto.builder()
                .productId(10)
                .batchNumber("ACH624")
                .expiryDate(LocalDate.of(2028, 10, 1))
                .quantityReceived(10)
                .packSize(1)
                .tradePrice(new BigDecimal("181.00"))
                .discountPercent(new BigDecimal("10.00"))
                .vatRate(BigDecimal.ZERO)
                .build();

        // Line 2: 1 bonus bottle @ 181.00, 100% discount, 0% VAT -> Excl 0.00, Disc 181.00, VAT 0.00
        SupplierInvoiceItemDto bonusLine = SupplierInvoiceItemDto.builder()
                .productId(10)
                .batchNumber("ACH624-BONUS")
                .expiryDate(LocalDate.of(2028, 10, 1))
                .quantityReceived(1)
                .packSize(1)
                .tradePrice(new BigDecimal("181.00"))
                .discountPercent(new BigDecimal("100.00"))
                .vatRate(BigDecimal.ZERO)
                .build();

        // Line 3: 3 packs (60s = 180 pcs) @ 500.00, 0% disc, 16% VAT -> Excl 1500.00, VAT 240.00, Total 1740.00
        SupplierInvoiceItemDto vatLine = SupplierInvoiceItemDto.builder()
                .productId(20)
                .batchNumber("CZ4066")
                .expiryDate(LocalDate.of(2027, 6, 30))
                .quantityReceived(3)
                .packSize(60)
                .tradePrice(new BigDecimal("500.00"))
                .discountPercent(BigDecimal.ZERO)
                .vatRate(new BigDecimal("16.00"))
                .build();

        CreateSupplierInvoiceRequest req = CreateSupplierInvoiceRequest.builder()
                .supplierId(4)
                .invoiceNumber("INVHL0485856")
                .invoiceDate(LocalDate.of(2026, 3, 16))
                .paymentStatus("PAID")
                .items(List.of(discountedLine, bonusLine, vatLine))
                .build();

        SupplierInvoice saved = supplierService.createSupplierInvoice(req);

        assertEquals(new BigDecimal("3129.00"), saved.getSubtotalExclVat());
        assertEquals(new BigDecimal("362.00"), saved.getDiscountAmount());
        assertEquals(new BigDecimal("240.00"), saved.getVatAmount());
        assertEquals(new BigDecimal("3369.00"), saved.getTotalAmount());

        // Bonus line must NOT overwrite product costPrice to 0.00 (remains 162.90 from line 1)
        assertEquals(new BigDecimal("162.90"), syrup.getCostPrice());

        // Tablets updated with VAT-inclusive landed pack cost (1740 / 3 = 580.00) and piece cost (9.67)
        assertEquals(new BigDecimal("580.00"), tablets.getCostPrice());
        assertEquals(new BigDecimal("9.67"), tablets.getPieceCostPrice());

        // 3 batches saved (10 pcs, 1 pc bonus, 180 pcs)
        verify(productBatchRepository, times(3)).save(any(ProductBatch.class));
        assertEquals(180, saved.getItems().get(2).getQuantityReceived());
    }
}
