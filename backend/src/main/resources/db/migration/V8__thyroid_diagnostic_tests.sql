INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000038','free-t4-ft4','Free T4 (FT4)','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000039','t4-total','T4 Total','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000040','free-t3-ft3','Free T3 (FT3)','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000041','anti-tpo','Anti TPO/A-TPO (Thyroid Peroxidase Antibody) / Anti-Microsomal Antibody','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,1200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000042','parathyroid-hormone-ipth','Parathyroid Hormone (iPTH)','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,1100,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000043','anti-tg-atg','Anti TG/ATG (Anti Thyroglobulin Antibody)','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,1200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000044','anti-thyroid-antibodies','Anti Thyroid Antibodies','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,2300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000045','thyroglobulin','Thyroglobulin','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,1200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Thyroid'
FROM diagnostic_tests
WHERE slug IN (
  'free-t4-ft4','t4-total','free-t3-ft3','anti-tpo',
  'parathyroid-hormone-ipth','anti-tg-atg','anti-thyroid-antibodies','thyroglobulin'
);
