INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Kidney'
FROM diagnostic_tests
WHERE slug IN (
  'complete-urine-examination-cue','creatinine','urea','uric-acid','electrolytes',
  'microalbumin-urine-spot','electrolytes-spot-urine',
  '24-hours-urinary-microalbumin','24-hours-urinary-phosphorous','gbm'
)
AND NOT EXISTS (
  SELECT 1 FROM diagnostic_test_categories existing
  WHERE existing.test_id = diagnostic_tests.id AND existing.category = 'Kidney'
);

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000135','culture-sensitivity-automated-urine','Culture and Sensitivity (Automated) - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,1400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000136','blood-urea-nitrogen-bun','Blood Urea Nitrogen (BUN)','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,220,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000137','urine-protein-creatinine-ratio-spot','Urine Protein Creatinine Ratio Spot','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,450,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000138','creatinine-spot-urine','Creatinine Spot - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,200,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000139','24-hours-urinary-calcium','24 Hours Urinary Calcium','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,330,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000140','24-hours-urinary-creatinine','24 Hours Urinary Creatinine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000141','24-hours-urinary-creatinine-clearance','24 Hours Urinary Creatinine Clearance','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000142','24-hours-urinary-electrolytes','24 Hours Urinary Electrolytes','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,450,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000143','24-hours-urinary-magnesium','24 Hours Urinary Magnesium','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,1000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000144','24-hours-urinary-urea-nitrogen','24 Hours Urinary Urea Nitrogen','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000145','24-hours-urinary-uric-acid','24 Hours Urinary Uric Acid','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000146','aldosterone-renin-activity-ratio','Aldosterone/Renin Activity Ratio','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,7000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000147','bence-jones-protein-bjp-urine','Bence Jones Protein (BJP) - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,400,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000148','calcium-creatinine-ratio-random-urine','Calcium Creatinine Ratio - Random Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,350,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000149','chlorides-urine-spot','Chlorides Urine Spot','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000150','chyle-urine','Chyle - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,250,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000151','potassium-urine','Potassium - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000152','sodium-urine','Sodium - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000153','urea-urine-spot','Urea Urine (Spot)','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,220,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000154','uric-acid-spot-urine','Uric Acid Spot - Urine','Kidney','Vijaya Diagnostic Centre','Hyderabad',NULL,350,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Kidney'
FROM diagnostic_tests
WHERE slug IN (
  'culture-sensitivity-automated-urine','blood-urea-nitrogen-bun',
  'urine-protein-creatinine-ratio-spot','creatinine-spot-urine',
  '24-hours-urinary-calcium','24-hours-urinary-creatinine',
  '24-hours-urinary-creatinine-clearance','24-hours-urinary-electrolytes',
  '24-hours-urinary-magnesium','24-hours-urinary-urea-nitrogen',
  '24-hours-urinary-uric-acid','aldosterone-renin-activity-ratio',
  'bence-jones-protein-bjp-urine','calcium-creatinine-ratio-random-urine',
  'chlorides-urine-spot','chyle-urine','potassium-urine','sodium-urine',
  'urea-urine-spot','uric-acid-spot-urine'
);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Bone'
FROM diagnostic_tests
WHERE slug = '24-hours-urinary-calcium';
