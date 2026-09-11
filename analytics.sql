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

-- 3. Reminder lift inside the long-lead segment
SELECT
  CASE WHEN reminder_hours IS NULL THEN 'none' ELSE 'reminded' END AS reminder,
  COUNT(*) AS long_lead_resolved,
  SUM(status = 'no_show') AS noshows,
  ROUND(100.0 * SUM(status = 'no_show') / COUNT(*), 1) AS noshow_pct
FROM appointments
WHERE status IN ('completed', 'no_show') AND lead_days > 21
GROUP BY 1
ORDER BY 1;

-- 4. Provider performance league
SELECT
  pr.name AS provider,
  pr.specialty,
  COUNT(*) AS resolved,
  SUM(a.status = 'no_show') AS noshows,
  ROUND(100.0 * SUM(a.status = 'no_show') / COUNT(*), 1) AS noshow_pct
FROM appointments a
JOIN providers pr ON pr.provider_id = a.provider_id
WHERE a.status IN ('completed', 'no_show')
GROUP BY pr.provider_id, pr.name, pr.specialty
ORDER BY noshow_pct DESC, pr.name;

-- 5. High-risk upcoming outreach queue
SELECT
  r.visit_at,
  r.mrn,
  r.provider_name,
  r.visit_type,
  r.risk_points,
  r.risk_band,
  CASE WHEN r.reminded = 0 THEN 'call' ELSE 'confirm' END AS outreach
FROM v_noshow_risk r
WHERE r.status = 'scheduled' AND r.risk_band IN ('high', 'medium')
ORDER BY r.risk_points DESC, r.visit_at;

-- 6. Rebooking exposure: patients with a prior no-show and a live upcoming visit
SELECT
  p.mrn,
  p.prior_noshows,
  COUNT(*) AS upcoming_visits,
  MIN(r.visit_at) AS next_visit,
  MAX(r.risk_points) AS top_risk_points
FROM v_noshow_risk r
JOIN patients p ON p.patient_id = r.patient_id
WHERE r.status = 'scheduled' AND p.prior_noshows > 0
GROUP BY p.patient_id, p.mrn, p.prior_noshows
ORDER BY top_risk_points DESC, next_visit;
