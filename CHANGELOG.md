# BADMINWOY v26.53.1 — Members Migration Preflight

## Changes
- Adds an ADMIN-only read-only Members migration dry-run endpoint.
- Validates required source headers and blocks unmapped columns, missing/duplicate MemberID values, active duplicate usernames/emails, login identifier completeness, and PIN states.
- Detects the exact Supabase Members target count before any import is considered. A non-empty target blocks first-time import pending an explicit reconciliation plan.
- Generates a server-side HMAC-SHA256 fingerprint over canonicalized Members rows. The key is obtained only from Script Properties and is never returned.
- Adds an Admin UI action in System Health & Diagnostics to run the preflight and display aggregate-only findings.
- Does not export member values, does not write to Supabase, does not modify Google Sheets, and does not change login/authentication behavior.

## Safety
- Google Sheets remains production source of truth.
- No SQL/schema migration is needed.
- No Supabase POST/PATCH/PUT/DELETE calls were added.
- PIN values and contact/profile fields are never returned to the browser.
