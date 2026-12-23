INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000067','prostate-specific-antigen-total','Prostate Specific Antigen (PSA) - Total','Prostate','Vijaya Diagnostic Centre','Hyderabad',NULL,750,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000068','prostate-specific-antigen-free-psa','Prostate Specific Antigen (PSA) - Free PSA','Prostate','Vijaya Diagnostic Centre','Hyderabad',NULL,900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000069','psa-with-free-psa-ratio','PSA with Free PSA Ratio','Prostate','Vijaya Diagnostic Centre','Hyderabad',NULL,1500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Prostate'
FROM diagnostic_tests
WHERE slug IN (
  'prostate-specific-antigen-total',
  'prostate-specific-antigen-free-psa',
  'psa-with-free-psa-ratio'
);
