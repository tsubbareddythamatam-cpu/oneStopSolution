INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000065','ferritin','Ferritin','COVID','Vijaya Diagnostic Centre','Hyderabad',NULL,950,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000066','sars-cov-2-igg-neutralizing-antibodies-quantitative','SARS-CoV-2 IgG (Neutralizing Antibodies)-Quantitative','COVID','Vijaya Diagnostic Centre','Hyderabad',NULL,990,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'COVID'
FROM diagnostic_tests
WHERE slug IN ('ferritin','sars-cov-2-igg-neutralizing-antibodies-quantitative');
