DROP VIEW IF EXISTS v_schedule_anomalies;
DROP VIEW IF EXISTS v_noshow_risk;
DROP VIEW IF EXISTS v_appointment_features;

CREATE VIEW v_appointment_features AS
SELECT
  a.appointment_id,
  a.patient_id,
  p.mrn,
  a.provider_id,
  pr.name AS provider_name,
  a.visit_at,
  a.lead_days,
  a.reminder_hours,
  CASE WHEN a.reminder_hours IS NULL THEN 0 ELSE 1 END AS reminded,
  a.status,
  a.visit_type,
  p.age,
  p.insurance,
  p.preferred_language,
  p.prior_noshows
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
JOIN providers pr ON pr.provider_id = a.provider_id;

CREATE VIEW v_noshow_risk AS
SELECT
  f.*,
  (CASE WHEN f.prior_noshows >= 2 THEN 3 WHEN f.prior_noshows = 1 THEN 1 ELSE 0 END
   + CASE WHEN f.lead_days > 21 THEN 3 WHEN f.lead_days > 7 THEN 2 ELSE 0 END
   + CASE WHEN f.reminded = 0 THEN 2 ELSE 0 END
   + CASE WHEN f.insurance = 'selfpay' THEN 1 ELSE 0 END
   + CASE WHEN f.visit_type = 'new' THEN 1 ELSE 0 END
   + CASE WHEN f.age < 30 THEN 1 ELSE 0 END) AS risk_points,
  CASE
    WHEN (CASE WHEN f.prior_noshows >= 2 THEN 3 WHEN f.prior_noshows = 1 THEN 1 ELSE 0 END
      + CASE WHEN f.lead_days > 21 THEN 3 WHEN f.lead_days > 7 THEN 2 ELSE 0 END
      + CASE WHEN f.reminded = 0 THEN 2 ELSE 0 END
      + CASE WHEN f.insurance = 'selfpay' THEN 1 ELSE 0 END
      + CASE WHEN f.visit_type = 'new' THEN 1 ELSE 0 END
      + CASE WHEN f.age < 30 THEN 1 ELSE 0 END) >= 7 THEN 'high'
    WHEN (CASE WHEN f.prior_noshows >= 2 THEN 3 WHEN f.prior_noshows = 1 THEN 1 ELSE 0 END
      + CASE WHEN f.lead_days > 21 THEN 3 WHEN f.lead_days > 7 THEN 2 ELSE 0 END
      + CASE WHEN f.reminded = 0 THEN 2 ELSE 0 END
      + CASE WHEN f.insurance = 'selfpay' THEN 1 ELSE 0 END
      + CASE WHEN f.visit_type = 'new' THEN 1 ELSE 0 END
      + CASE WHEN f.age < 30 THEN 1 ELSE 0 END) >= 3 THEN 'medium'
    ELSE 'low'
  END AS risk_band
FROM v_appointment_features f;

CREATE VIEW v_schedule_anomalies AS
SELECT a.appointment_id,
       CASE
         WHEN a.lead_days != CAST(julianday(a.visit_at) - julianday(a.scheduled_at) AS INTEGER) THEN 'lead_days_mismatch'
         WHEN a.visit_at <= a.scheduled_at THEN 'visit_not_after_schedule'
         WHEN a.reminder_hours IS NOT NULL AND a.reminder_hours > a.lead_days * 24 THEN 'reminder_after_visit'
         ELSE 'unknown'
       END AS anomaly
FROM appointments a
WHERE a.lead_days != CAST(julianday(a.visit_at) - julianday(a.scheduled_at) AS INTEGER)
   OR a.visit_at <= a.scheduled_at
   OR (a.reminder_hours IS NOT NULL AND a.reminder_hours > a.lead_days * 24);
