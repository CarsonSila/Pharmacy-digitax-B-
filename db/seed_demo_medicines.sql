-- PharmaCore demo catalogue: illustrative Kenyan retail prices in KES.
-- DEMO DATA ONLY. Not supplier quotations, clinical guidance, or verified KRA tax advice.
-- Verify product registration, pack size, prescription status, tax class and prices
-- with a licensed pharmacist, supplier and tax adviser before real-world use.
USE pharmacore_db;

INSERT INTO products
(sku, barcode, brand_name, generic_name, category_id, base_unit_id, tax_class_id, hs_code,
 prescription_required, cost_price, selling_price, reorder_level)
VALUES
('PARA-500',NULL,'Panadol 500mg Tablets','Paracetamol 500mg',2,1,1,'3004.90.00',0,2.50,5.00,100),
('PARA-1G',NULL,'Paracetamol 1g Tablets','Paracetamol 1000mg',2,1,1,'3004.90.00',0,4.00,8.00,60),
('IBU-200',NULL,'Brufen 200mg Tablets','Ibuprofen 200mg',2,1,1,'3004.90.00',0,3.00,7.00,60),
('IBU-400',NULL,'Brufen 400mg Tablets','Ibuprofen 400mg',2,1,1,'3004.90.00',0,5.00,10.00,60),
('DICLO-50',NULL,'Diclofenac 50mg Tablets','Diclofenac sodium 50mg',1,1,1,'3004.90.00',1,4.00,9.00,30),
('DICLO-GEL',NULL,'Voltaren Emulgel 1% 50g','Diclofenac diethylamine 1%',2,5,1,'3004.90.00',0,260.00,390.00,10),
('ASA-75',NULL,'Aspirin 75mg Tablets','Acetylsalicylic acid 75mg',1,1,1,'3004.90.00',1,2.00,5.00,50),
('CET-10',NULL,'Zyrtec 10mg Tablets','Cetirizine 10mg',2,1,1,'3004.90.00',0,8.00,15.00,30),
('LORA-10',NULL,'Clarityne 10mg Tablets','Loratadine 10mg',2,1,1,'3004.90.00',0,7.00,15.00,30),
('CHLOR-4',NULL,'Chlorpheniramine 4mg Tablets','Chlorpheniramine maleate 4mg',2,1,1,'3004.90.00',0,1.50,4.00,50),
('AMOX-250',NULL,'Amoxil 250mg Capsules','Amoxicillin 250mg',1,1,1,'3004.90.00',1,8.00,15.00,30),
('AMOX-500',NULL,'Amoxil 500mg Capsules','Amoxicillin 500mg',1,1,1,'3004.90.00',1,15.00,25.00,50),
('AUG-625',NULL,'Augmentin 625mg Tablets','Amoxicillin/clavulanic acid 500/125mg',1,1,1,'3004.90.00',1,38.00,55.00,20),
('AZI-500',NULL,'Zithromax 500mg Tablets','Azithromycin 500mg',1,1,1,'3004.90.00',1,35.00,55.00,15),
('AZI-250',NULL,'Azithromycin 250mg Tablets','Azithromycin 250mg',1,1,1,'3004.90.00',1,18.00,30.00,20),
('CEFIX-200',NULL,'Cefixime 200mg Tablets','Cefixime 200mg',1,1,1,'3004.90.00',1,25.00,40.00,20),
('CEFU-500',NULL,'Cefuroxime 500mg Tablets','Cefuroxime axetil 500mg',1,1,1,'3004.90.00',1,30.00,48.00,20),
('CIPRO-500',NULL,'Ciprofloxacin 500mg Tablets','Ciprofloxacin 500mg',1,1,1,'3004.90.00',1,8.00,15.00,30),
('METRO-400',NULL,'Flagyl 400mg Tablets','Metronidazole 400mg',1,1,1,'3004.90.00',1,4.00,8.00,30),
('DOXY-100',NULL,'Doxycycline 100mg Capsules','Doxycycline 100mg',1,1,1,'3004.90.00',1,5.00,10.00,30),
('FLUCO-150',NULL,'Fluconazole 150mg Capsule','Fluconazole 150mg',1,1,1,'3004.90.00',1,12.00,25.00,20),
('NYST-SUSP',NULL,'Nystatin Oral Suspension 30ml','Nystatin 100,000 IU/ml',1,4,1,'3004.90.00',1,90.00,140.00,10),
('ORS',NULL,'Dioralyte ORS Sachets','Oral rehydration salts',2,6,1,'3004.90.00',0,18.00,30.00,40),
('ZINC-20',NULL,'Zinc 20mg Tablets','Zinc sulfate equivalent 20mg',2,1,1,'3004.90.00',0,3.00,7.00,40),
('OMEP-20',NULL,'Losec 20mg Capsules','Omeprazole 20mg',1,1,1,'3004.90.00',1,8.00,16.00,40),
('PANTO-40',NULL,'Pantoprazole 40mg Tablets','Pantoprazole 40mg',1,1,1,'3004.90.00',1,10.00,20.00,30),
('GAVISCON',NULL,'Gaviscon Original 150ml','Alginate/antacid oral suspension',2,4,1,'3004.90.00',0,300.00,430.00,10),
('MAG-TRIS',NULL,'Maalox Suspension 200ml','Aluminium hydroxide/magnesium hydroxide',2,4,1,'3004.90.00',0,210.00,320.00,10),
('LOPER-2',NULL,'Imodium 2mg Capsules','Loperamide 2mg',2,1,1,'3004.90.00',0,9.00,18.00,20),
('BISAC-5',NULL,'Bisacodyl 5mg Tablets','Bisacodyl 5mg',2,1,1,'3004.90.00',0,3.00,7.00,20),
('LACT-SYR',NULL,'Lactulose Syrup 200ml','Lactulose 3.35g/5ml',2,4,1,'3004.90.00',0,180.00,260.00,10),
('SALBUT-INH',NULL,'Ventolin Inhaler 100mcg','Salbutamol 100mcg/dose',1,4,1,'3004.90.00',1,420.00,600.00,8),
('BECLO-INH',NULL,'Beclometasone Inhaler 50mcg','Beclometasone dipropionate',1,4,1,'3004.90.00',1,350.00,520.00,8),
('MONT-10',NULL,'Montelukast 10mg Tablets','Montelukast 10mg',1,1,1,'3004.90.00',1,12.00,25.00,20),
('PRED-5',NULL,'Prednisolone 5mg Tablets','Prednisolone 5mg',1,1,1,'3004.90.00',1,3.00,7.00,30),
('DEXA-05',NULL,'Dexamethasone 0.5mg Tablets','Dexamethasone 0.5mg',1,1,1,'3004.90.00',1,2.00,6.00,20),
('AMLO-5',NULL,'Amlodipine 5mg Tablets','Amlodipine 5mg',1,1,1,'3004.90.00',1,3.00,8.00,50),
('AMLO-10',NULL,'Amlodipine 10mg Tablets','Amlodipine 10mg',1,1,1,'3004.90.00',1,5.00,12.00,30),
('LOSAR-50',NULL,'Losartan 50mg Tablets','Losartan potassium 50mg',1,1,1,'3004.90.00',1,6.00,14.00,30),
('ENAL-10',NULL,'Enalapril 10mg Tablets','Enalapril maleate 10mg',1,1,1,'3004.90.00',1,4.00,10.00,30),
('HCTZ-25',NULL,'Hydrochlorothiazide 25mg Tablets','Hydrochlorothiazide 25mg',1,1,1,'3004.90.00',1,2.00,6.00,30),
('ATOR-20',NULL,'Atorvastatin 20mg Tablets','Atorvastatin 20mg',1,1,1,'3004.90.00',1,8.00,18.00,30),
('SIMVA-20',NULL,'Simvastatin 20mg Tablets','Simvastatin 20mg',1,1,1,'3004.90.00',1,5.00,12.00,20),
('METF-500',NULL,'Glucophage 500mg Tablets','Metformin 500mg',1,1,1,'3004.90.00',1,3.00,7.00,60),
('METF-850',NULL,'Metformin 850mg Tablets','Metformin 850mg',1,1,1,'3004.90.00',1,4.00,9.00,40),
('GLIC-80',NULL,'Gliclazide 80mg Tablets','Gliclazide 80mg',1,1,1,'3004.90.00',1,5.00,12.00,30),
('INS-NPH',NULL,'Human Insulin NPH 10ml','Isophane insulin 100IU/ml',1,4,1,'3004.90.00',1,650.00,900.00,5),
('LEVOTH-50',NULL,'Levothyroxine 50mcg Tablets','Levothyroxine sodium 50mcg',1,1,1,'3004.90.00',1,4.00,10.00,30),
('FERRO',NULL,'Ferrous Sulphate 200mg Tablets','Ferrous sulfate 200mg',2,1,1,'3004.90.00',0,2.00,5.00,50),
('FOLIC-5',NULL,'Folic Acid 5mg Tablets','Folic acid 5mg',2,1,1,'3004.90.00',0,2.00,5.00,50),
('CAL-D',NULL,'Calcium + Vitamin D Tablets','Calcium carbonate/cholecalciferol',3,1,3,'3004.90.00',0,8.00,18.00,30),
('MULTI',NULL,'Centrum Adult Multivitamin','Multivitamin/mineral',3,1,3,'3004.90.00',0,22.00,38.00,20),
('VIT-C-500',NULL,'Vitamin C 500mg Tablets','Ascorbic acid 500mg',3,1,3,'3004.90.00',0,3.00,8.00,40),
('VIT-D3',NULL,'Vitamin D3 1000IU Capsules','Cholecalciferol 1000IU',3,1,3,'3004.90.00',0,6.00,15.00,30),
('B-COMPLEX',NULL,'Vitamin B-Complex Tablets','Vitamin B complex',3,1,3,'3004.90.00',0,3.00,8.00,30),
('OMEGA3',NULL,'Omega-3 Fish Oil 1000mg','Fish oil 1000mg',3,1,3,'3004.90.00',0,18.00,35.00,20),
('PROBIOTIC',NULL,'Probiotic Capsules','Lactobacillus blend',3,1,3,'3004.90.00',0,20.00,40.00,15),
('GLUCOSE',NULL,'Glucose Powder 100g','Dextrose powder',3,6,3,'3004.90.00',0,45.00,75.00,10),
('EYE-LUBE',NULL,'Lubricating Eye Drops 10ml','Hypromellose eye drops',2,4,1,'3004.90.00',0,90.00,140.00,10),
('CHLOR-EYE',NULL,'Chloramphenicol Eye Drops 10ml','Chloramphenicol 0.5%',1,4,1,'3004.90.00',1,75.00,120.00,10),
('CIPRO-EAR',NULL,'Ciprofloxacin Ear Drops 5ml','Ciprofloxacin 0.3%',1,4,1,'3004.90.00',1,130.00,190.00,8),
('POVIDONE',NULL,'Betadine Antiseptic Solution 100ml','Povidone iodine 10%',2,4,1,'3004.90.00',0,180.00,260.00,10),
('CHLORHEX',NULL,'Chlorhexidine Mouthwash 200ml','Chlorhexidine gluconate 0.2%',2,4,1,'3004.90.00',0,160.00,240.00,10),
('CLOTRI-CRM',NULL,'Canesten Cream 20g','Clotrimazole 1%',2,5,1,'3004.90.00',0,130.00,200.00,10),
('HYDRO-CRM',NULL,'Hydrocortisone Cream 15g','Hydrocortisone 1%',2,5,1,'3004.90.00',0,75.00,120.00,10),
('MUPIRO',NULL,'Mupirocin Ointment 15g','Mupirocin 2%',1,5,1,'3004.90.00',1,180.00,260.00,8),
('ACYCLO-CRM',NULL,'Acyclovir Cream 5g','Aciclovir 5%',1,5,1,'3004.90.00',1,110.00,170.00,8),
('CALAMINE',NULL,'Calamine Lotion 100ml','Calamine lotion',2,4,1,'3004.90.00',0,90.00,140.00,10),
('SUN-50',NULL,'Nivea Sun Protect SPF50 100ml','Sunscreen lotion SPF50',4,4,3,'3004.90.00',0,950.00,1350.00,6),
('PETROLEUM',NULL,'Vaseline Petroleum Jelly 250ml','White soft paraffin',4,4,3,'3004.90.00',0,180.00,260.00,10),
('BABY-LOTION',NULL,'Johnson''s Baby Lotion 200ml','Baby skin lotion',4,4,3,'3004.90.00',0,250.00,350.00,10),
('HAND-SAN',NULL,'Alcohol Hand Sanitizer 500ml','Ethanol hand sanitizer',4,4,3,'3004.90.00',0,180.00,280.00,10),
('TOOTHPASTE',NULL,'Colgate Total Toothpaste 100g','Fluoride toothpaste',4,5,3,'3004.90.00',0,160.00,230.00,10),
('TOOTHBRUSH',NULL,'Soft Toothbrush','Manual toothbrush',4,1,3,'3004.90.00',0,35.00,70.00,20),
('CONDOM',NULL,'Durex Extra Safe 3 Pack','Latex condoms',4,1,3,'3004.90.00',0,180.00,260.00,10),
('PREG-TEST',NULL,'Home Pregnancy Test Kit','Urine hCG rapid test',5,1,2,'3004.90.00',0,70.00,120.00,10),
('THERMO',NULL,'Digital Thermometer','Digital clinical thermometer',5,1,2,'3004.90.00',0,250.00,400.00,5),
('BP-MONITOR',NULL,'Digital Blood Pressure Monitor','Automatic BP monitor',5,1,2,'3004.90.00',0,2200.00,3200.00,3),
('GLUCO-METER',NULL,'Blood Glucose Meter Kit','Glucose monitoring device',5,1,2,'3004.90.00',0,900.00,1400.00,3),
('GLUCO-STRIP',NULL,'Glucose Test Strips 50s','Blood glucose test strips',5,1,2,'3004.90.00',0,700.00,1050.00,5),
('SYR-5',NULL,'5ml Disposable Syringe','Sterile disposable syringe',5,1,2,'3004.90.00',0,8.00,15.00,50),
('SYR-10',NULL,'10ml Disposable Syringe','Sterile disposable syringe',5,1,2,'3004.90.00',0,12.00,22.00,40),
('GLOVE-M',NULL,'Nitrile Examination Gloves Medium','Nitrile gloves',5,1,2,'3004.90.00',0,18.00,30.00,100),
('MASK',NULL,'3-Ply Surgical Face Masks','Disposable surgical mask',5,1,2,'3004.90.00',0,8.00,15.00,100),
('GAUZE',NULL,'Sterile Gauze Swabs 10x10cm','Sterile gauze dressing',5,1,2,'3004.90.00',0,12.00,25.00,50),
('BANDAGE',NULL,'Crepe Bandage 10cm','Elastic support bandage',5,1,2,'3004.90.00',0,65.00,100.00,15),
('PLASTER',NULL,'Adhesive Plaster Pack','Adhesive wound dressings',5,1,2,'3004.90.00',0,55.00,90.00,15),
('COTTON',NULL,'Absorbent Cotton Wool 100g','Medical cotton wool',5,1,2,'3004.90.00',0,90.00,140.00,10),
('NEB-MASK',NULL,'Nebulizer Mask Kit','Nebulizer accessories',5,1,2,'3004.90.00',0,180.00,280.00,5),
('WALKER',NULL,'Walking Stick Adjustable','Mobility aid',5,1,2,'3004.90.00',0,650.00,950.00,2),
('VIT-A',NULL,'Vitamin A 10,000IU Capsules','Retinol 10,000IU',3,1,3,'3004.90.00',0,4.00,10.00,30),
('IRON-SYR',NULL,'Iron Supplement Syrup 200ml','Ferrous supplement syrup',3,4,3,'3004.90.00',0,140.00,220.00,10),
('KIDS-MULTI',NULL,'Children''s Multivitamin Syrup 100ml','Paediatric multivitamin',3,4,3,'3004.90.00',0,180.00,280.00,10),
('COUGH-DRY',NULL,'Dry Cough Syrup 100ml','Dextromethorphan formulation',2,4,1,'3004.90.00',0,120.00,190.00,10),
('COUGH-EXPECT',NULL,'Expectorant Cough Syrup 100ml','Guaifenesin formulation',2,4,1,'3004.90.00',0,110.00,180.00,10),
('SALINE',NULL,'Normal Saline 0.9% 500ml','Sodium chloride solution',5,4,2,'3004.90.00',0,90.00,140.00,10),
('EYE-PAD',NULL,'Sterile Eye Pads Pack','Eye dressing',5,1,2,'3004.90.00',0,80.00,130.00,5),
('THERM-PATCH',NULL,'Cooling Gel Patch','Cooling gel patch',5,1,2,'3004.90.00',0,100.00,160.00,8),
('ANTACID-TAB',NULL,'Antacid Chewable Tablets','Calcium carbonate antacid',2,1,1,'3004.90.00',0,4.00,10.00,30),
('MOUTH-ORS',NULL,'ORS Ready-to-Drink 200ml','Oral rehydration solution',2,4,1,'3004.90.00',0,35.00,60.00,20),
('NASAL-SAL',NULL,'Sterile Saline Nasal Spray 30ml','Sodium chloride nasal spray',2,4,1,'3004.90.00',0,110.00,170.00,10),
('OXYMET',NULL,'Oxymetazoline Nasal Spray 10ml','Oxymetazoline 0.05%',2,4,1,'3004.90.00',0,140.00,210.00,8),
('ARTEM',NULL,'Artemether/Lumefantrine 20/120mg 24s','Artemether/lumefantrine',1,1,1,'3004.90.00',1,90.00,140.00,20),
('MALARIA-RDT',NULL,'Malaria Rapid Diagnostic Test','Malaria antigen test kit',5,1,2,'3004.90.00',0,90.00,150.00,10),
('INS-PEN-NEEDLE',NULL,'Insulin Pen Needles 5mm 100s','Pen needles',5,1,2,'3004.90.00',0,650.00,950.00,3),
('LIDO',NULL,'Lidocaine 2% Injection 20ml','Lidocaine hydrochloride 2%',1,4,1,'3004.90.00',1,120.00,190.00,5),
('ADREN',NULL,'Adrenaline Injection 1mg/ml','Epinephrine 1mg/ml',1,4,1,'3004.90.00',1,70.00,120.00,5),
('VITK',NULL,'Vitamin K Injection 10mg/ml','Phytomenadione',1,4,1,'3004.90.00',1,180.00,270.00,5),
('KETO-EYE',NULL,'Ketotifen Eye Drops 5ml','Ketotifen 0.025%',1,4,1,'3004.90.00',1,180.00,270.00,5),
('ECONAZOLE',NULL,'Econazole Cream 15g','Econazole nitrate 1%',2,5,1,'3004.90.00',0,120.00,190.00,8),
('ZINC-OX',NULL,'Zinc Oxide Cream 50g','Zinc oxide barrier cream',4,5,3,'3004.90.00',0,120.00,180.00,8),
('BABY-DIAPER',NULL,'Baby Diaper Rash Cream 50g','Barrier cream',4,5,3,'3004.90.00',0,160.00,240.00,8),
('WOUND-SPRAY',NULL,'Antiseptic Wound Spray 100ml','Antiseptic topical spray',5,4,2,'3004.90.00',0,140.00,220.00,8)
ON DUPLICATE KEY UPDATE
 brand_name=VALUES(brand_name), generic_name=VALUES(generic_name),
 category_id=VALUES(category_id), base_unit_id=VALUES(base_unit_id),
 tax_class_id=VALUES(tax_class_id), prescription_required=VALUES(prescription_required),
 cost_price=VALUES(cost_price), selling_price=VALUES(selling_price),
 reorder_level=VALUES(reorder_level), is_active=1;

INSERT INTO product_batches
(product_id, batch_number, manufacturing_date, expiry_date, cost_price, quantity_available, supplier_name)
SELECT p.product_id, CONCAT('DEMO-', p.sku, '-2026A'), '2026-01-15', '2028-12-31',
       p.cost_price, d.quantity, 'Demo Wholesale Supplier Kenya'
FROM products p
JOIN (
 SELECT 'PARA-500' AS sku, 1200 AS quantity
 UNION ALL
 SELECT 'PARA-1G' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'IBU-200' AS sku, 600 AS quantity
 UNION ALL
 SELECT 'IBU-400' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'DICLO-50' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'DICLO-GEL' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'ASA-75' AS sku, 400 AS quantity
 UNION ALL
 SELECT 'CET-10' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'LORA-10' AS sku, 220 AS quantity
 UNION ALL
 SELECT 'CHLOR-4' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'AMOX-250' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'AMOX-500' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'AUG-625' AS sku, 160 AS quantity
 UNION ALL
 SELECT 'AZI-500' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'AZI-250' AS sku, 120 AS quantity
 UNION ALL
 SELECT 'CEFIX-200' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'CEFU-500' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'CIPRO-500' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'METRO-400' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'DOXY-100' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'FLUCO-150' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'NYST-SUSP' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'ORS' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'ZINC-20' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'OMEP-20' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'PANTO-40' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'GAVISCON' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'MAG-TRIS' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'LOPER-2' AS sku, 120 AS quantity
 UNION ALL
 SELECT 'BISAC-5' AS sku, 120 AS quantity
 UNION ALL
 SELECT 'LACT-SYR' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'SALBUT-INH' AS sku, 30 AS quantity
 UNION ALL
 SELECT 'BECLO-INH' AS sku, 25 AS quantity
 UNION ALL
 SELECT 'MONT-10' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'PRED-5' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'DEXA-05' AS sku, 150 AS quantity
 UNION ALL
 SELECT 'AMLO-5' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'AMLO-10' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'LOSAR-50' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'ENAL-10' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'HCTZ-25' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'ATOR-20' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'SIMVA-20' AS sku, 150 AS quantity
 UNION ALL
 SELECT 'METF-500' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'METF-850' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'GLIC-80' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'INS-NPH' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'LEVOTH-50' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'FERRO' AS sku, 400 AS quantity
 UNION ALL
 SELECT 'FOLIC-5' AS sku, 400 AS quantity
 UNION ALL
 SELECT 'CAL-D' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'MULTI' AS sku, 120 AS quantity
 UNION ALL
 SELECT 'VIT-C-500' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'VIT-D3' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'B-COMPLEX' AS sku, 200 AS quantity
 UNION ALL
 SELECT 'OMEGA3' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'PROBIOTIC' AS sku, 80 AS quantity
 UNION ALL
 SELECT 'GLUCOSE' AS sku, 60 AS quantity
 UNION ALL
 SELECT 'EYE-LUBE' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'CHLOR-EYE' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'CIPRO-EAR' AS sku, 30 AS quantity
 UNION ALL
 SELECT 'POVIDONE' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'CHLORHEX' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'CLOTRI-CRM' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'HYDRO-CRM' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'MUPIRO' AS sku, 30 AS quantity
 UNION ALL
 SELECT 'ACYCLO-CRM' AS sku, 30 AS quantity
 UNION ALL
 SELECT 'CALAMINE' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'SUN-50' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'PETROLEUM' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'BABY-LOTION' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'HAND-SAN' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'TOOTHPASTE' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'TOOTHBRUSH' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'CONDOM' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'PREG-TEST' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'THERMO' AS sku, 25 AS quantity
 UNION ALL
 SELECT 'BP-MONITOR' AS sku, 12 AS quantity
 UNION ALL
 SELECT 'GLUCO-METER' AS sku, 15 AS quantity
 UNION ALL
 SELECT 'GLUCO-STRIP' AS sku, 25 AS quantity
 UNION ALL
 SELECT 'SYR-5' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'SYR-10' AS sku, 250 AS quantity
 UNION ALL
 SELECT 'GLOVE-M' AS sku, 600 AS quantity
 UNION ALL
 SELECT 'MASK' AS sku, 500 AS quantity
 UNION ALL
 SELECT 'GAUZE' AS sku, 300 AS quantity
 UNION ALL
 SELECT 'BANDAGE' AS sku, 80 AS quantity
 UNION ALL
 SELECT 'PLASTER' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'COTTON' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'NEB-MASK' AS sku, 25 AS quantity
 UNION ALL
 SELECT 'WALKER' AS sku, 10 AS quantity
 UNION ALL
 SELECT 'VIT-A' AS sku, 150 AS quantity
 UNION ALL
 SELECT 'IRON-SYR' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'KIDS-MULTI' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'COUGH-DRY' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'COUGH-EXPECT' AS sku, 45 AS quantity
 UNION ALL
 SELECT 'SALINE' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'EYE-PAD' AS sku, 25 AS quantity
 UNION ALL
 SELECT 'THERM-PATCH' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'ANTACID-TAB' AS sku, 180 AS quantity
 UNION ALL
 SELECT 'MOUTH-ORS' AS sku, 120 AS quantity
 UNION ALL
 SELECT 'NASAL-SAL' AS sku, 40 AS quantity
 UNION ALL
 SELECT 'OXYMET' AS sku, 30 AS quantity
 UNION ALL
 SELECT 'ARTEM' AS sku, 100 AS quantity
 UNION ALL
 SELECT 'MALARIA-RDT' AS sku, 50 AS quantity
 UNION ALL
 SELECT 'INS-PEN-NEEDLE' AS sku, 15 AS quantity
 UNION ALL
 SELECT 'LIDO' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'ADREN' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'VITK' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'KETO-EYE' AS sku, 20 AS quantity
 UNION ALL
 SELECT 'ECONAZOLE' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'ZINC-OX' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'BABY-DIAPER' AS sku, 35 AS quantity
 UNION ALL
 SELECT 'WOUND-SPRAY' AS sku, 35 AS quantity
) d ON d.sku=p.sku
WHERE NOT EXISTS (
 SELECT 1 FROM product_batches b
 WHERE b.product_id=p.product_id AND b.batch_number=CONCAT('DEMO-',p.sku,'-2026A')
);
