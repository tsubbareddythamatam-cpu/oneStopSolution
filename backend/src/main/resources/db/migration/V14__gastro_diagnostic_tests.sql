INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000074','amylase','Amylase','Gastro','Vijaya Diagnostic Centre','Hyderabad',NULL,500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Gastro'
FROM diagnostic_tests
WHERE slug = 'amylase';
