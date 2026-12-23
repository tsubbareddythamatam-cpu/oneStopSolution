CREATE TABLE users (
  id UUID PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20) UNIQUE,
  password_hash VARCHAR(255),
  status VARCHAR(30) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE providers (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  provider_type VARCHAR(30) NOT NULL,
  verification_status VARCHAR(30) NOT NULL,
  public_profile_status VARCHAR(30) NOT NULL,
  display_name VARCHAR(150) NOT NULL,
  specialty VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  consultation_fee NUMERIC(12,2),
  currency VARCHAR(3) DEFAULT 'INR',
  created_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE home_services (
  id UUID PRIMARY KEY,
  category VARCHAR(50) NOT NULL,
  name VARCHAR(150) NOT NULL,
  description VARCHAR(1000),
  active BOOLEAN NOT NULL DEFAULT TRUE,
  amount NUMERIC(12,2),
  currency VARCHAR(3) DEFAULT 'INR'
);

CREATE TABLE availability_slots (
  id UUID PRIMARY KEY,
  provider_id UUID NOT NULL REFERENCES providers(id),
  start_at TIMESTAMP WITH TIME ZONE NOT NULL,
  end_at TIMESTAMP WITH TIME ZONE NOT NULL,
  status VARCHAR(30) NOT NULL,
  version BIGINT NOT NULL DEFAULT 0
);

CREATE TABLE home_service_bookings (
  id UUID PRIMARY KEY,
  patient_id UUID REFERENCES users(id),
  service_id UUID NOT NULL REFERENCES home_services(id),
  address_id UUID,
  start_at TIMESTAMP WITH TIME ZONE NOT NULL,
  end_at TIMESTAMP WITH TIME ZONE NOT NULL,
  status VARCHAR(30) NOT NULL,
  amount NUMERIC(12,2),
  currency VARCHAR(3),
  care_requirements VARCHAR(2000),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE booking_assignments (
  id UUID PRIMARY KEY,
  booking_id UUID NOT NULL REFERENCES home_service_bookings(id),
  provider_id UUID NOT NULL REFERENCES providers(id),
  assignment_status VARCHAR(30) NOT NULL,
  sequence INTEGER NOT NULL,
  accepted_at TIMESTAMP WITH TIME ZONE,
  expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE international_enquiries (
  id UUID PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  email VARCHAR(255) NOT NULL,
  country VARCHAR(100) NOT NULL,
  treatment_interest VARCHAR(500) NOT NULL,
  consent BOOLEAN NOT NULL,
  status VARCHAR(30) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE audit_events (
  id UUID PRIMARY KEY,
  actor_id UUID,
  action VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_id VARCHAR(100) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL,
  metadata VARCHAR(2000)
);

CREATE INDEX idx_providers_search ON providers(provider_type, verification_status, city, specialty);
CREATE INDEX idx_slots_provider_time ON availability_slots(provider_id, start_at, end_at);
CREATE INDEX idx_bookings_status ON home_service_bookings(status, start_at);
