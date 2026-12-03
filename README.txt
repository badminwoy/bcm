BADMINWOY v26.53.0 — SUPABASE MEMBERS SHADOW READ
Build: 26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01

This release adds an Admin-only, read-only count comparison for the Members module. Supabase is queried with GET /rest/v1/members?select=id&limit=0 and Prefer: count=exact. Only Content-Range count metadata is used; no member rows or personal data are returned.

Google Sheets remains the active production database. No records are migrated or written to Supabase. Login, attendance, matches, EXP/ELO, finance, and all other application workflows remain unchanged.

Deploy Code.gs, index.html, client.html and styles.html together as a new Apps Script Web App version. Preserve SUPABASE_URL and SUPABASE_SECRET_KEY in Script Properties and preserve all existing manifest OAuth scopes.

Run local tests with:
  node tests/test_diagnostics_serialization.js
  node tests/test_supabase_shadow_read.js

See README.md, DEPLOYMENT.md, SUPABASE_INTEGRATION.md and QA_REPORT.md for details.
