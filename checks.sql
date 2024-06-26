DROP TABLE IF EXISTS temp.expectations;
CREATE TEMP TABLE expectations (name TEXT, actual INTEGER, want INTEGER);
INSERT INTO expectations (name, actual, want) VALUES
  ('resolved_rows', (SELECT COUNT(*) FROM appointments WHERE status IN ('completed','no_show')), 13),
  ('noshows', (SELECT COUNT(*) FROM appointments WHERE status = 'no_show'), 6),
  ('negative_risk_scores', (SELECT COUNT(*) FROM v_noshow_risk WHERE risk_points < 0), 0),
  ('orphan_provider_rows', (SELECT COUNT(*) FROM v_appointment_features WHERE provider_name IS NULL), 0),
  ('cancelled_as_resolved', (SELECT COUNT(*) FROM appointments WHERE status = 'cancelled' AND status IN ('completed','no_show')), 0);
SELECT name, actual, want FROM expectations WHERE actual IS NOT want;
SELECT COUNT(*) AS checks_passed FROM expectations WHERE actual IS want;
