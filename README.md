# Clinic No-Show Risk Pack

Outpatient clinics lose provider time to missed appointments but rarely quantify which scheduling patterns drive no-shows. This SQLite analytics pack models patients, providers, and appointments, then scores upcoming visits by risk and measures reminder lift across lead-time buckets.

**Stack:** SQL  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Schema plus 29 realistic appointments covering completed, no-show, cancelled, and upcoming visits
- Lead-time bucket, reminder lift, and provider league analytics queries
- Weighted risk view with high, medium, and low bands feeding an outreach queue
- Thirteen-plus assertions in checks.sql including schedule-date anomaly detection

## Quick start
```bash
Run sqlite3 :memory: ".read schema.sql" ".read seed.sql" ".read views.sql" ".read analytics.sql" to see all reports, or pipe each file into a persistent clinic.db. Verify the pack with sqlite3 :memory: ".read schema.sql" ".read seed.sql" ".read views.sql" ".read checks.sql"; failures print as rows and checks_passed should equal checks_total.
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `analytics.sql`
- `checks.sql`
- `docs/DEVLOG.md`
- `schema.sql`
- `seed.sql`
- `views.sql`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
