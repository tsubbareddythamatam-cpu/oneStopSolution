INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000177','iron','Iron','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000178','total-iron-binding-capacity-tibc','Total Iron Binding Capacity (TIBC)','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,1000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000179','abnormal-haemoglobin-study','Abnormal Haemoglobin Study','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,2500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000180','peripheral-smear','Peripheral Smear','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000181','reticulocyte-count','Reticulocyte Count','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,180,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000182','acute-leukemia-advanced-panel','Acute Leukemia - Advanced Panel','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,14000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000183','acute-leukemia-basic-panel','Acute Leukemia - Basic Panel','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,9000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000184','mch','MCH','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000185','mchc','MCHC','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000186','mcv','MCV','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000187','packed-cell-volume-pcv-hematocrit-hct','Packed Cell Volume (PCV) / Hematocrit (HCT)','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,180,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000188','rbc-count','RBC Count','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,150,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000189','rbc-indices-mcv-mch-mchc','RBC Indices (MCV, MCH, MCHC)','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000190','red-cell-distribution-width-rdw','Red Cell Distribution Width (RDW)','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,180,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000191','rh-antibody-titre','RH-Antibody Titre','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000192','sickle-cell-test','Sickle Cell Test','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Anemia'
FROM diagnostic_tests
WHERE slug IN (
  'iron','total-iron-binding-capacity-tibc','abnormal-haemoglobin-study',
  'peripheral-smear','reticulocyte-count','acute-leukemia-advanced-panel',
  'acute-leukemia-basic-panel','mch','mchc','mcv',
  'packed-cell-volume-pcv-hematocrit-hct','rbc-count','rbc-indices-mcv-mch-mchc',
  'red-cell-distribution-width-rdw','rh-antibody-titre','sickle-cell-test'
);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Anemia'
FROM diagnostic_tests
WHERE slug IN (
  'complete-blood-picture-cbp','haemogram','ferritin',
  'bone-marrow-reporting','intrinsic-factor-iga'
)
AND NOT EXISTS (
  SELECT 1 FROM diagnostic_test_categories existing
  WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Anemia'
);
