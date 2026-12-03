BADMINWOY v26.52.5 — DIAGNOSTICS RPC SERIALIZATION FIX
Build: 26.52.5_DIAGNOSTICS_RPC_SERIALIZATION_FIX-01

This release fixes unsafe Date values in the System Diagnostics RPC payload. SystemErrors timestamps are now sent as ISO strings and the whole health report is sanitized before google.script.run returns it. Frontend response normalization provides clearer feedback for backend/frontend contract mismatches.

Deploy Code.gs, index.html, client.html and styles.html together as a new Apps Script Web App version. Keep the v26.52.4 deployment as rollback. Preserve the Script Properties SUPABASE_URL and SUPABASE_SECRET_KEY. If appsscript.json contains explicit oauthScopes, ensure script.external_request is included without removing existing scopes.

Google Sheets remains the production database. Supabase is still only probed read-only from Admin System Diagnostics. No Supabase data writes or production data migration are included.

Run local regression tests with: node tests/test_diagnostics_serialization.js
See README.md, DEPLOYMENT.md, SUPABASE_INTEGRATION.md and QA_REPORT.md for details.
