DROP TABLE IF EXISTS temp.expectations;
CREATE TEMP TABLE expectations (name TEXT, actual INTEGER, want INTEGER);
INSERT INTO expectations (name, actual, want) VALUES
  ('resolved_visits', (SELECT COUNT(*) FROM appointments WHERE status IN ('completed','no_show')), 21),
  ('completed_visits', (SELECT COUNT(*) FROM appointments WHERE status = 'completed'), 13),
  ('noshows', (SELECT COUNT(*) FROM appointments WHERE status = 'no_show'), 8),
  ('cancelled_visits', (SELECT COUNT(*) FROM appointments WHERE status = 'cancelled'), 2),
  ('long_lead_noshows', (SELECT SUM(status = 'no_show') FROM appointments WHERE status IN ('completed','no_show') AND lead_days > 21), 6),
  ('no_reminder_resolved', (SELECT COUNT(*) FROM appointments WHERE status IN ('completed','no_show') AND reminder_hours IS NULL), 5),
  ('no_reminder_noshows', (SELECT SUM(status = 'no_show') FROM appointments WHERE status IN ('completed','no_show') AND reminder_hours IS NULL), 4),
  ('provider2_noshows', (SELECT COUNT(*) FROM appointments WHERE provider_id = 2 AND status = 'no_show'), 4),
  ('scheduled_visits', (SELECT COUNT(*) FROM appointments WHERE status = 'scheduled'), 6),
  ('high_risk_upcoming', (SELECT COUNT(*) FROM v_noshow_risk WHERE status = 'scheduled' AND risk_band = 'high'), 3),
  ('medium_risk_upcoming', (SELECT COUNT(*) FROM v_noshow_risk WHERE status = 'scheduled' AND risk_band = 'medium'), 2),
  ('low_risk_upcoming', (SELECT COUNT(*) FROM v_noshow_risk WHERE status = 'scheduled' AND risk_band = 'low'), 1),
  ('schedule_date_anomalies', (SELECT COUNT(*) FROM v_schedule_anomalies), 0),
  ('duplicate_mrns', (SELECT COUNT(*) - COUNT(DISTINCT mrn) FROM patients), 0),
  ('scores_out_of_range', (SELECT COUNT(*) FROM v_noshow_risk WHERE risk_points < 0 OR risk_points > 12), 0);
SELECT name, actual, want FROM expectations WHERE actual IS NOT want;
SELECT COUNT(*) AS checks_passed, (SELECT COUNT(*) FROM expectations) AS checks_total FROM expectations WHERE actual IS want;
