INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000161','sputum-for-afb-day-1','Sputum for AFB (Day 1)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000162','automated-tb-culture-sputum-1st-hour','Automated Mycobacterial / TB Culture - Sputum (1st Hour)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000163','automated-tb-culture-sputum-2nd-hour','Automated Mycobacterial / TB Culture - Sputum (2nd Hour)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000164','automated-tb-culture-sputum-3rd-hour','Automated Mycobacterial / TB Culture - Sputum (3rd Hour)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000165','automated-tb-culture-sputum-day-1','Automated Mycobacterial / TB Culture - Sputum (Day 1)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000166','automated-tb-culture-sputum-day-2','Automated Mycobacterial / TB Culture - Sputum (Day 2)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000167','automated-tb-culture-sputum-day-3','Automated Mycobacterial / TB Culture - Sputum (Day 3)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,1700,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000168','genexpert-mtb-rif-pcr-urine','GeneXpert MTB/RIF PCR - Urine','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,2600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000169','mtb-ntm-pcr-sputum','MTB and NTM PCR - Sputum','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,3000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000170','mtb-ntm-pcr-urine','MTB and NTM PCR - Urine','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,3000,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000171','smear-afb-zn-stain-stool','Smear for AFB / Ziehl-Neelsen Stain - Stool','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000172','smear-afb-zn-stain-urine','Smear for AFB / Ziehl-Neelsen Stain - Urine','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000173','smear-afb-zn-stain-urine-day-1','Smear for AFB / Ziehl-Neelsen Stain - Urine Day 1','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000174','smear-afb-zn-stain-urine-day-2','Smear for AFB / Ziehl-Neelsen Stain - Urine Day 2','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000175','smear-afb-zn-stain-urine-day-3','Smear for AFB / Ziehl-Neelsen Stain - Urine Day 3','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000176','sputum-for-afb-day-2','Sputum for AFB (Day 2)','Tuberculosis (TB)','Vijaya Diagnostic Centre','Hyderabad',NULL,480,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);

INSERT INTO diagnostic_test_categories (test_id, category)
SELECT id, 'Tuberculosis (TB)'
FROM diagnostic_tests
WHERE slug IN (
  'sputum-for-afb-day-1','automated-tb-culture-sputum-1st-hour',
  'automated-tb-culture-sputum-2nd-hour','automated-tb-culture-sputum-3rd-hour',
  'automated-tb-culture-sputum-day-1','automated-tb-culture-sputum-day-2',
  'automated-tb-culture-sputum-day-3','genexpert-mtb-rif-pcr-urine',
  'mtb-ntm-pcr-sputum','mtb-ntm-pcr-urine','smear-afb-zn-stain-stool',
  'smear-afb-zn-stain-urine','smear-afb-zn-stain-urine-day-1',
  'smear-afb-zn-stain-urine-day-2','smear-afb-zn-stain-urine-day-3',
  'sputum-for-afb-day-2'
);
