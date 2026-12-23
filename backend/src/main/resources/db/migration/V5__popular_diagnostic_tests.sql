UPDATE diagnostic_tests
SET amount = 130, category = 'Diabetes'
WHERE slug = 'fasting-plasma-glucose';

UPDATE diagnostic_tests
SET category = CASE slug
  WHEN 'post-lunch-glucose' THEN 'Diabetes'
  WHEN 'glycated-hemoglobin-hba1c' THEN 'Diabetes'
  WHEN 'complete-urine-examination-cue' THEN 'Kidney'
  WHEN 'microalbumin-urine-spot' THEN 'Kidney'
  WHEN 'lipid-profile' THEN 'Heart'
  WHEN 'urea' THEN 'Kidney'
  WHEN 'electrolytes' THEN 'Kidney'
  WHEN 'electrolytes-spot-urine' THEN 'Kidney'
  WHEN 'uric-acid' THEN 'Kidney'
  WHEN 'creatinine' THEN 'Kidney'
END
WHERE slug IN (
  'post-lunch-glucose','glycated-hemoglobin-hba1c','complete-urine-examination-cue',
  'microalbumin-urine-spot','lipid-profile','urea','electrolytes',
  'electrolytes-spot-urine','uric-acid','creatinine'
);

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000012','complete-blood-picture-cbp','Complete Blood Picture (CBP)','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,420,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000013','thyroid-profile','Thyroid Profile','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,720,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000014','liver-function-test-lft-a','Liver Function Test (LFT-A)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,730,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000015','tsh-ultrasensitive','Thyroid Stimulating Hormone (TSH)- Ultrasensitive','Thyroid','Vijaya Diagnostic Centre','Hyderabad',NULL,360,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000016','erythrocyte-sedimentation-rate-esr','Erythrocyte Sedimentation Rate (ESR)','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,320,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000017','random-plasma-glucose','Random Plasma Glucose','Diabetes','Vijaya Diagnostic Centre','Hyderabad',NULL,130,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000018','c-reactive-protein-crp','C-Reactive Protein (CRP)','Fever','Vijaya Diagnostic Centre','Hyderabad',NULL,530,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000019','vitamin-b12','Vitamin B12','Vitamins','Vijaya Diagnostic Centre','Hyderabad',NULL,1400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000020','calcium','Calcium','Bone','Vijaya Diagnostic Centre','Hyderabad',NULL,330,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000021','vitamin-d-total','Vitamin D Total','Vitamins','Vijaya Diagnostic Centre','Hyderabad',NULL,1900,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000022','haemogram','Haemogram','Anemia','Vijaya Diagnostic Centre','Hyderabad',NULL,540,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000023','sgpt-alt','SGPT/ALT (Alanine Transaminase)','Liver','Vijaya Diagnostic Centre','Hyderabad',NULL,240,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);
