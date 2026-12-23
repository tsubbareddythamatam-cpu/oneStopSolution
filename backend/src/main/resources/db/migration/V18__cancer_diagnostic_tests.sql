INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000155','bone-marrow-reporting','Bone Marrow Reporting','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,1000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000156','cll-clpd-advanced-panel','CLL/CLPD (Chronic Lymphoproliferative Disorder) - Advanced Panel','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,15500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000157','cll-clpd-basic-panel','CLL/CLPD (Chronic Lymphoproliferative Disorder) - Basic Panel','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,10000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000158','flow-cytometry-cd20-count','Flow Cytometry CD20 Count','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,3000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000159','kappa-lambda-light-chains-cytoplasmic-flowcytometry','Kappa & Lambda Light Chains (Cytoplasmic) - Flow Cytometry - WB EDTA','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,3900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000160','kappa-lambda-light-chains-surface-flowcytometry','Kappa & Lambda Light Chains (Surface) - Flow Cytometry - WB EDTA','Cancer','Vijaya Diagnostic Centre','Hyderabad',NULL,3900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Cancer'
FROM diagnostic_tests
WHERE slug IN (
  'bone-marrow-reporting','cll-clpd-advanced-panel','cll-clpd-basic-panel',
  'flow-cytometry-cd20-count','kappa-lambda-light-chains-cytoplasmic-flowcytometry',
  'kappa-lambda-light-chains-surface-flowcytometry'
);
