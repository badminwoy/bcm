# QA Report — BADMINWOY v26.52.4

Scope: v26.52.4 Supabase read-only backend connectivity adapter, built on the actual v26.52.3 GitHub Database Foundation. Google Sheets remains the active app data store.

## Static checks — PASS

- `Code.gs`, `client.html` and `styles.html` pass Node.js syntax parsing.
- Backend/frontend version pairing is consistent: `26.52.4` / `26.52.4_SUPABASE_READONLY_ADAPTER-01`.
- All 146 direct literal frontend RPC names detected by the current static scan resolve to backend API declarations; 200 backend API functions are declared.
- 542 backend function declarations were detected with no duplicate function names.
- Static `index.html` contains 135 unique IDs and no duplicates.
- The adapter is only called from the existing `apiAdminGetSystemHealth(token)` flow, which calls `requireAdmin_(token)` before starting diagnostics.
- System Diagnostics renders check results from the generic `diagnosticChecks` collection, so the new External database check uses the existing PASS/WARNING/FAIL/SKIPPED contract without a new UI route.
- The adapter makes GET requests only and enforces a 20-second HTTP timeout. No Supabase POST/PATCH/DELETE code or app data routing was added.
- Probe URL is fixed to `public.members` with `select=id&limit=0`; no member records are requested.
- The `sb_secret_` key is sent only in the `apikey` header, not as a Bearer JWT. Legacy service_role JWTs receive the legacy Authorization header.
- Diagnostics result objects contain only connection status, a safe message, HTTP status and timestamp; they do not contain the secret key.
- Existing `database/schema.sql` and the initial Supabase migration remain byte-identical; the schema was not changed or rerun.
- Static inventory: 57 tables, 57 RLS enable statements and 57 service_role table grants in the unchanged SQL source.

## Isolated adapter tests — PASS (16 cases; mocked UrlFetchApp/Script Properties)

1. Missing URL/key returns SKIPPED rather than PASS.
2. Non-HTTPS/non-Supabase project URL is rejected.
3. Publishable key is rejected.
4. HTTP 200 returns PASS.
5. The exact probe path is `GET /rest/v1/members?select=id&limit=0`.
6. New `sb_secret_` key is sent in the `apikey` header.
7. New `sb_secret_` key is not sent as `Authorization: Bearer`.
8. The key is absent from the returned diagnostic result.
9. HTTP 401 returns FAIL.
10. HTTP 404 returns FAIL.
11. HTTP 429 returns WARNING.
12. HTTP 503 returns WARNING.
13. Network exception returns WARNING.
14. Legacy `service_role` JWT is accepted.
15. Legacy `service_role` JWT receives its Authorization Bearer header.
16. Legacy `anon` JWT is rejected.

These are isolated code tests, not a live Apps Script or Supabase connection test.

## Release packaging checks — PASS

- All release JSON build reports parse successfully.
- The source migration SQL and `database/schema.sql` are byte-identical and were not modified.
- The source package includes the complete four-file Apps Script pairing and the Supabase schema/docs.
- Final SHA-256 manifests are generated and checked against the packaged files.
- GitHub repository bundle and Apps Script deployment bundle pass ZIP integrity tests; the deployment ZIP contains the four matching app source files.

## Not tested / deployment acceptance required

- Live request from the user's Apps Script project using its actual Script Properties.
- Whether `SUPABASE_URL` and `SUPABASE_SECRET_KEY` are present in the same Apps Script project used by the deployed Web App.
- Supabase Data API status, actual key validity, network reachability and API gateway permissions.
- Whether `UrlFetchApp` external-request authorization has been granted in that Apps Script project.
- Any Supabase INSERT/UPDATE/DELETE; these operations are intentionally absent.
- Data migration, row-count reconciliation, user-specific RLS policies and production cutover.
- Full live application browser/mobile regression. Existing application flows were not redirected to Supabase.

## Deployment acceptance sequence

1. Keep the prior v26.52.3 deployment available.
2. Replace the four application source files together with v26.52.4 and deploy a new Web App version.
3. Sign in as ADMIN and run System Diagnostics.
4. Confirm `Supabase database connectivity` returns PASS. If SKIPPED, verify the exact Script Property names. If FAIL, inspect safe diagnostic details and Supabase API logs; do not share the key.
5. Confirm existing login, Dashboard, Community, sessions, attendance, Game Day/referee, matches, EXP/ELO, finance, chat, notifications, Academy, Arcade and Merchandise continue to use Google Sheets and behave unchanged.
6. Do not import production data or enable any Supabase writes in this phase.

## Test honesty

No live Supabase request, live Apps Script execution, production row change, member data migration, browser screenshot, or production workflow was executed by this build process. The user's report that schema verification succeeded is treated as user-provided environment status, not independently verified from this container.
