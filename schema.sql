PRAGMA foreign_keys = ON;

CREATE TABLE patients (
  patient_id INTEGER PRIMARY KEY,
  mrn TEXT NOT NULL UNIQUE,
  age INTEGER NOT NULL CHECK (age >= 0),
  insurance TEXT NOT NULL CHECK (insurance IN ('public','private','selfpay')),
  preferred_language TEXT NOT NULL DEFAULT 'en',
  prior_noshows INTEGER NOT NULL DEFAULT 0 CHECK (prior_noshows >= 0)
);

CREATE TABLE providers (
  provider_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  specialty TEXT NOT NULL
);

CREATE TABLE appointments (
  appointment_id INTEGER PRIMARY KEY,
  patient_id INTEGER NOT NULL REFERENCES patients(patient_id),
  provider_id INTEGER NOT NULL REFERENCES providers(provider_id),
  scheduled_at TEXT NOT NULL,
  visit_at TEXT NOT NULL,
  lead_days INTEGER NOT NULL CHECK (lead_days >= 0),
  reminder_hours INTEGER CHECK (reminder_hours IS NULL OR reminder_hours > 0),
  status TEXT NOT NULL CHECK (status IN ('scheduled','completed','no_show','cancelled')),
  visit_type TEXT NOT NULL CHECK (visit_type IN ('new','follow_up','annual'))
);
