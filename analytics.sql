-- 1. No-show rate by scheduling lead time (resolved visits only)
SELECT
  CASE WHEN lead_days <= 7 THEN '0-7' WHEN lead_days <= 21 THEN '8-21' ELSE '22+' END AS lead_bucket,
  COUNT(*) AS resolved,
  SUM(status = 'no_show') AS noshows,
  ROUND(100.0 * SUM(status = 'no_show') / COUNT(*), 1) AS noshow_pct
FROM appointments
WHERE status IN ('completed', 'no_show')
GROUP BY 1
ORDER BY 1;

-- 2. Reminder coverage vs no-show rate (resolved visits only)
SELECT
  CASE WHEN reminder_hours IS NULL THEN 'none' ELSE 'reminded' END AS reminder,
  COUNT(*) AS resolved,
  SUM(status = 'no_show') AS noshows,
  ROUND(100.0 * SUM(status = 'no_show') / COUNT(*), 1) AS noshow_pct
FROM appointments
WHERE status IN ('completed', 'no_show')
GROUP BY 1
ORDER BY 1;
