CREATE TABLE diagnostic_test_categories (
  test_id UUID NOT NULL REFERENCES diagnostic_tests(id),
  category VARCHAR(100) NOT NULL,
  PRIMARY KEY (test_id, category)
);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, category FROM diagnostic_tests WHERE active = TRUE;

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Diabetes'
FROM diagnostic_tests
WHERE slug IN (
  'creatinine',
  'liver-function-test-lft-a',
  'microalbumin-urine-spot'
);

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000024','post-breakfast-glucose','Post Breakfast Glucose','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,130,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000025','insulin-fasting','Insulin (Fasting)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,850,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000026','c-peptide-random','C-Peptide (Random)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000027','24-hours-urinary-microalbumin','24 Hours Urinary Microalbumin','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000028','a1c-derived-average-glucose-adag','A1C Derived Average Glucose (ADAG)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000029','acetone-ketone-bodies-urine','Acetone / Ketone Bodies - Urine','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,180,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000030','homa-index-homa-ir','HOMA Index (HOMA IR)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,1500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000031','insulin-3-samples-with-glucose','Insulin (3 Samples with Glucose)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,3150,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000032','insulin-5-samples-with-glucose','Insulin (5 Samples with Glucose)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,3200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000033','insulin-post-prandial','Insulin (Post Prandial)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,850,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000034','insulin-random','Insulin (Random)','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,850,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Diabetes'
FROM diagnostic_tests
WHERE slug IN (
  'post-breakfast-glucose',
  'insulin-fasting',
  'c-peptide-random',
  '24-hours-urinary-microalbumin',
  'a1c-derived-average-glucose-adag',
  'acetone-ketone-bodies-urine',
  'homa-index-homa-ir',
  'insulin-3-samples-with-glucose',
  'insulin-5-samples-with-glucose',
  'insulin-post-prandial',
  'insulin-random'
);
