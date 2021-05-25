INSERT INTO patients (patient_id, mrn, age, insurance, preferred_language, prior_noshows) VALUES
  (1, 'MRN-1001', 34, 'private', 'en', 0),
  (2, 'MRN-1002', 71, 'public', 'es', 1),
  (3, 'MRN-1003', 26, 'selfpay', 'en', 2),
  (4, 'MRN-1004', 58, 'public', 'en', 0),
  (5, 'MRN-1005', 45, 'private', 'fr', 1),
  (6, 'MRN-1006', 19, 'selfpay', 'en', 3),
  (7, 'MRN-1007', 66, 'public', 'en', 0),
  (8, 'MRN-1008', 39, 'private', 'es', 0),
  (9, 'MRN-1009', 52, 'public', 'en', 1),
  (10, 'MRN-1010', 28, 'selfpay', 'ar', 2);

INSERT INTO providers (provider_id, name, specialty) VALUES
  (1, 'Dr. Okafor', 'Family Medicine'),
  (2, 'Dr. Lin', 'Internal Medicine'),
  (3, 'Dr. Silva', 'Behavioral Health');

INSERT INTO appointments (appointment_id, patient_id, provider_id, scheduled_at, visit_at, lead_days, reminder_hours, status, visit_type) VALUES
  (1, 1, 1, '2025-12-20', '2026-01-05', 16, 24, 'completed', 'follow_up'),
  (2, 2, 1, '2025-12-28', '2026-01-06', 9, 72, 'completed', 'annual'),
  (3, 3, 2, '2025-12-01', '2026-01-07', 37, NULL, 'no_show', 'new'),
  (4, 4, 1, '2026-01-07', '2026-01-08', 1, 24, 'completed', 'follow_up'),
  (5, 5, 3, '2025-12-10', '2026-01-09', 30, 72, 'no_show', 'follow_up'),
  (6, 6, 2, '2025-11-20', '2026-01-12', 53, NULL, 'no_show', 'new'),
  (7, 7, 1, '2026-01-04', '2026-01-13', 9, 24, 'completed', 'annual'),
  (8, 8, 2, '2026-01-12', '2026-01-14', 2, 24, 'completed', 'new'),
  (9, 9, 3, '2025-12-20', '2026-01-15', 26, NULL, 'no_show', 'follow_up'),
  (10, 10, 2, '2025-12-15', '2026-01-16', 32, 24, 'no_show', 'new'),
  (11, 1, 1, '2026-01-10', '2026-01-19', 9, 72, 'completed', 'follow_up'),
  (12, 2, 3, '2025-12-25', '2026-01-20', 26, 24, 'completed', 'follow_up'),
  (13, 3, 1, '2026-01-14', '2026-01-21', 7, 24, 'no_show', 'new');
