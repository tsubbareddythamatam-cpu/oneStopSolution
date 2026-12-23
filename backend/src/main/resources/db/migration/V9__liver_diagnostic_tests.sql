INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000046','hepatitis-b-surface-antigen-automated','Hepatitis B Surface Antigen - Automated','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000047','hepatitis-c-virus-antibodies-automated','Hepatitis C Virus Antibodies - Automated','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,720,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000048','bilirubin','Bilirubin','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000049','sgot-ast','SGOT/AST (Aspartate Transaminase)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,240,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000050','liver-basic-profile-autoimmune','Liver Basic Profile (Autoimmune)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,5000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000051','hbs-ag-hepatitis-b-surface-antigen-rapid','HBS Ag - Hepatitis B Surface Antigen - Rapid','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,410,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000052','hcv-hepatitis-c-virus-antibodies-rapid','HCV - Hepatitis C Virus Antibodies - Rapid','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000053','alkaline-phosphatase-alp','Alkaline Phosphatase (ALP)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,220,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000054','bile-salts-pigments-urine','Bile Salts & Bile Pigments - Urine','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,180,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000055','hbv-pcr-quantitative','Hepatitis B Virus (HBV) PCR - Quantitative','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,7500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000056','protein-ag-ratio','Protein A/G Ratio','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000057','hepatitis-b-envelope-antigen','Hepatitis B Envelope Antigen','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,1400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000058','ama-with-dilutions','AMA with Dilutions','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,2800,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000059','free-androgen-index-fai','Free Androgen Index (FAI)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,5400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000060','globulin','Globulin','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000061','hbv-pcr-qualitative','Hepatitis B Virus (HBV) PCR - Qualitative','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,4250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000062','hcv-pcr-qualitative','Hepatitis C Virus (HCV) PCR - Qualitative','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,4000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000063','hepatitis-e-virus-antibodies-igm','Hepatitis E Virus Antibodies - IgM','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,1500,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000064','soluble-liver-antigen-sla','Soluble Liver Antigen (SLA)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,2200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Liver'
FROM diagnostic_tests
WHERE slug IN (
  'hepatitis-b-surface-antigen-automated',
  'hepatitis-c-virus-antibodies-automated',
  'bilirubin',
  'sgot-ast',
  'liver-basic-profile-autoimmune',
  'hbs-ag-hepatitis-b-surface-antigen-rapid',
  'hcv-hepatitis-c-virus-antibodies-rapid',
  'alkaline-phosphatase-alp',
  'bile-salts-pigments-urine',
  'hbv-pcr-quantitative',
  'protein-ag-ratio',
  'hepatitis-b-envelope-antigen',
  'ama-with-dilutions',
  'free-androgen-index-fai',
  'globulin',
  'hbv-pcr-qualitative',
  'hcv-pcr-qualitative',
  'hepatitis-e-virus-antibodies-igm',
  'soluble-liver-antigen-sla'
);
