INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Heart'
FROM diagnostic_tests
WHERE slug = 'lipid-profile'
  AND NOT EXISTS (
    SELECT 1 FROM diagnostic_test_categories existing
    WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Heart'
  );

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000119','cholesterol-total','Cholesterol Total','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000120','creatine-kinase-cpk','Creatine Kinase (CPK)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,350,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000121','homocysteine','Homocysteine','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,1100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000122','high-sensitive-crp-hs-crp','High Sensitive C-Reactive Protein (hs-CRP)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,450,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000123','triglycerides','Triglycerides','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,260,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000124','troponin-i-high-sensitivity-tnih-quantitative','Troponin I High Sensitivity (TNIH) - Quantitative','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,1800,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000125','troponin-t-quantitative','Troponin T - Quantitative','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,1000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000126','angiotensin-converting-enzyme-ace','Angiotensin Converting Enzyme (ACE)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,1100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000127','homocysteine-plasma','Homocysteine - Plasma','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,1000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000128','troponin-t-qualitative','Troponin T - Qualitative','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000129','apolipoprotein-b-apo-b','Apolipoprotein B (Apo B)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000130','apolipoprotein-a1-apo-a1','Apolipoprotein A1 (Apo A1)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000131','cholesterol-hdl','Cholesterol HDL','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000132','cholesterol-ldl-direct','Cholesterol LDL Direct','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,220,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000133','lipoprotein-a-lp-a','Lipoprotein - a (LP-a)','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,800,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000134','vldl-cholesterol','VLDL Cholesterol','Heart','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Heart'
FROM diagnostic_tests
WHERE slug IN (
  'cholesterol-total','creatine-kinase-cpk','homocysteine','high-sensitive-crp-hs-crp',
  'triglycerides','troponin-i-high-sensitivity-tnih-quantitative','troponin-t-quantitative',
  'angiotensin-converting-enzyme-ace','homocysteine-plasma','troponin-t-qualitative',
  'apolipoprotein-b-apo-b','apolipoprotein-a1-apo-a1','cholesterol-hdl',
  'cholesterol-ldl-direct','lipoprotein-a-lp-a','vldl-cholesterol'
);
