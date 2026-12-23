INSERT INTO providers (id,user_id,provider_type,verification_status,public_profile_status,display_name,specialty,city,postal_code,consultation_fee,currency,created_at)
VALUES
  ('10000000-0000-0000-0000-000000000001', NULL, 'DOCTOR', 'VERIFIED', 'PUBLISHED', 'Dr. Ananya Rao', 'Cardiology', 'Hyderabad', '500032', 900, 'INR', CURRENT_TIMESTAMP),
  ('10000000-0000-0000-0000-000000000002', NULL, 'DOCTOR', 'VERIFIED', 'PUBLISHED', 'Dr. Vikram Mehta', 'Orthopaedics', 'Hyderabad', '500081', 750, 'INR', CURRENT_TIMESTAMP),
  ('10000000-0000-0000-0000-000000000003', NULL, 'Nurse', 'VERIFIED', 'PUBLISHED', 'Nurse Kavya Sharma', 'Home Nursing', 'Hyderabad', '500032', 800, 'INR', CURRENT_TIMESTAMP);

INSERT INTO home_services (id,category,name,description,active,amount,currency)
VALUES
  ('20000000-0000-0000-0000-000000000001', 'Home Nursing', 'Post-discharge nursing', 'Qualified nursing support after hospital discharge', TRUE, 1600, 'INR'),
  ('20000000-0000-0000-0000-000000000002', 'Physiotherapy', 'Physiotherapy visit', 'In-home physiotherapy and rehabilitation', TRUE, 1200, 'INR'),
  ('20000000-0000-0000-0000-000000000003', 'Diagnostics', 'Home sample collection', 'Sample collection from a supported address', TRUE, 350, 'INR');
