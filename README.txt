BADMINWOY v26.52.4 — SUPABASE READ-ONLY BACKEND ADAPTER
Build signature: 26.52.4_SUPABASE_READONLY_ADAPTER-01

SOURCE BASELINE
Continues directly from v26.52.3 Community & Navigation Refinement. The v26.52.3 source and verified 57-table Supabase schema remain preserved.

PATCH SCOPE
- Adds a server-side Supabase configuration reader using SUPABASE_URL and SUPABASE_SECRET_KEY from Apps Script Script Properties.
- Validates the URL as an official HTTPS Supabase project URL.
- Accepts an sb_secret_ server key or a legacy service_role JWT only; rejects publishable/anon keys.
- Adds a narrow read-only REST GET helper. This release intentionally has no Supabase POST, PATCH or DELETE function.
- Adds an Admin System Diagnostics connectivity check against public.members using select=id&limit=0. Zero member rows are requested.
- Keeps the Supabase secret on the Apps Script server; the key is never returned to the client or written to logs.
- Preserves existing Google Sheets application reads and writes. No data migration, schema change, authentication replacement or production source switch.
- All v26.52.1 stability fixes, v26.52.2 motion improvements, and v26.52.3 Community/navigation changes remain included.

DEPLOYMENT
1. Preserve v26.52.3 as the rollback version.
2. Replace Code.gs, index.html, client.html and styles.html together from this release. styles.html is unchanged but remains part of the source pairing.
3. Confirm Script Properties in this exact Apps Script project: SUPABASE_URL and SUPABASE_SECRET_KEY.
4. Save the project and deploy a NEW Web App version with the current execution identity and access settings.
5. Sign in as ADMIN and open Admin Panel > System Diagnostics.
6. Run Diagnostics and inspect the Supabase database connectivity check.
7. Verify other workflows still use Google Sheets. Do not import records or disable Sheets.

SAFETY LIMITATIONS
A PASS proves only that the configured key can reach the Supabase Data API and the public.members endpoint responds to a zero-row probe. It does not prove all 57 tables are correct, RLS is suitable for member-facing access, or data has migrated.
Supabase secret keys bypass RLS and therefore remain server-side only. No real Supabase HTTP call was performed during the build. Live Apps Script deployment is required to validate the user's Script Properties and project authorization.

ROLLBACK
Restore the v26.52.3 Code.gs and matching frontend files or select the prior deployment version. This release has no Supabase writes, so no database cleanup is needed.
