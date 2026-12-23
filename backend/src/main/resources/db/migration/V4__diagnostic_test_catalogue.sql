CREATE TABLE diagnostic_tests (
  id UUID PRIMARY KEY,
  slug VARCHAR(160) NOT NULL UNIQUE,
  name VARCHAR(200) NOT NULL,
  category VARCHAR(100) NOT NULL,
  provider_name VARCHAR(160) NOT NULL,
  city VARCHAR(100) NOT NULL,
  preparation VARCHAR(500),
  amount NUMERIC(12,2) NOT NULL,
  currency VARCHAR(3) NOT NULL DEFAULT 'INR',
  collection_modes VARCHAR(200),
  source_url VARCHAR(500) NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX idx_diagnostic_tests_name ON diagnostic_tests(active, name);

INSERT INTO diagnostic_tests
  (id,slug,name,category,provider_name,city,preparation,amount,currency,collection_modes,source_url,active)
VALUES
  ('30000000-0000-0000-0000-000000000001','fasting-plasma-glucose','Fasting Plasma Glucose','Blood glucose','Vijaya Diagnostic Centre','Hyderabad','Overnight fasting required',120,'INR','Home collection, Lab visit','https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000002','post-lunch-glucose','Post Lunch Glucose','Blood glucose','Vijaya Diagnostic Centre','Hyderabad',NULL,130,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000003','glycated-hemoglobin-hba1c','Glycated Hemoglobin (HbA1c)','Blood glucose','Vijaya Diagnostic Centre','Hyderabad',NULL,630,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000004','complete-urine-examination-cue','Complete Urine Examination (CUE)','Urine','Vijaya Diagnostic Centre','Hyderabad',NULL,300,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000005','microalbumin-urine-spot','Microalbumin Urine - Spot','Urine','Vijaya Diagnostic Centre','Hyderabad',NULL,600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000006','lipid-profile','Lipid Profile','Blood test','Vijaya Diagnostic Centre','Hyderabad',NULL,720,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000007','urea','Urea','Blood test','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000008','electrolytes','Electrolytes','Blood test','Vijaya Diagnostic Centre','Hyderabad',NULL,600,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000009','electrolytes-spot-urine','Electrolytes Spot - Urine','Urine','Vijaya Diagnostic Centre','Hyderabad',NULL,450,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000010','uric-acid','Uric Acid','Blood test','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE),
  ('30000000-0000-0000-0000-000000000011','creatinine','Creatinine','Blood test','Vijaya Diagnostic Centre','Hyderabad',NULL,280,'INR',NULL,'https://www.vijayadiagnostic.com/',TRUE);
