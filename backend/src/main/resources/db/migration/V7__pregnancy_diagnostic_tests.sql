INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000035','beta-hcg','Beta HCG','Pregnancy','Vijaya Diagnostic Centre','Hyderabad',NULL,950,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000036','urine-hcg-pregnancy-test','Urine for hCG (Pregnancy Test)','Pregnancy','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000037','inhibin-a','Inhibin-A','Pregnancy','Vijaya Diagnostic Centre','Hyderabad',NULL,2000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Pregnancy'
FROM diagnostic_tests
WHERE slug IN ('beta-hcg','urine-hcg-pregnancy-test','inhibin-a');
