INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Bone'
FROM diagnostic_tests
WHERE slug IN ('calcium', 'vitamin-d-total')
  AND NOT EXISTS (
    SELECT 1 FROM diagnostic_test_categories existing
    WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Bone'
  );

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000070','vitamin-d-total-d2-d3','Vitamin D Total (D2+D3)','Bone','Vijaya Diagnostic Centre','Hyderabad',NULL,1900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000071','24-hours-urinary-free-light-chains-kappa-lambda','24 Hours Urinary Free Light Chains Kappa and Lambda','Bone','Vijaya Diagnostic Centre','Hyderabad',NULL,5800,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000072','24-hours-urinary-phosphorous','24 Hours Urinary Phosphorous','Bone','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000073','p1np-procollagen-type-1-amino-terminal-propeptide','P1NP (Procollagen Type 1 Amino Terminal Propeptide)','Bone','Vijaya Diagnostic Centre','Hyderabad',NULL,2200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Bone'
FROM diagnostic_tests
WHERE slug IN (
  'vitamin-d-total-d2-d3',
  '24-hours-urinary-free-light-chains-kappa-lambda',
  '24-hours-urinary-phosphorous',
  'p1np-procollagen-type-1-amino-terminal-propeptide'
);
