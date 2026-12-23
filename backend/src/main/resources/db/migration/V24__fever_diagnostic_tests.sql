INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Fever'
FROM diagnostic_tests
WHERE slug = 'complete-urine-examination-cue'
AND NOT EXISTS (
  SELECT 1 FROM diagnostic_test_categories existing
  WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Fever'
);

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000193','dengue-ns1-antigen-elisa','Dengue NS1 Antigen - ELISA','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,1800,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000194','malaria-parasite-smear','Malaria Parasite (Smear)','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,370,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000195','malaria-parasite-f-v-rapid','Malaria Parasite F & V (Rapid)','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,660,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000196','malaria-parasite-qbc','Malaria Parasite (QBC)','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,550,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000197','dengue-ns1-antigen-spot','Dengue NS1 Antigen - Spot','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,1300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Fever'
FROM diagnostic_tests
WHERE slug IN (
  'dengue-ns1-antigen-elisa','malaria-parasite-smear','malaria-parasite-f-v-rapid',
  'malaria-parasite-qbc','dengue-ns1-antigen-spot'
);
