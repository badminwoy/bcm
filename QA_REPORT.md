# QA Report — BADMINWOY v26.52.5

## Scope
Fix the System Diagnostics RPC response issue in the v26.52.4 Supabase read-only adapter release. Google Sheets remains the active application data store.

## Root-cause finding
`readSystemErrorDiagnostics_(spreadsheet)` read the `SystemErrors.DateTime` column with `getValues()` and copied the raw cell value into `recentErrorRows[].dateTime`. The system logger stores this field as a JavaScript `Date` (`appendSystemErrorRecord_` writes `new Date()`). Raw Date objects are not a safe value to return through the `google.script.run` client RPC contract. This creates a concrete serialization hazard in the Diagnostics response when recent error records exist.

This source-level defect is confirmed. The exact live execution path in the user's deployment was not accessible, so the report does not claim that this was the only possible cause of the observed runtime error.

## Implemented repair
- Normalize recent SystemErrors timestamps to ISO 8601 strings.
- Sanitize the full Diagnostics response recursively before it is returned to the browser.
- Convert Date values to ISO strings, omit undefined/function object fields, convert non-finite numbers to null, and guard circular references.
- Validate the `{ success: true, health: {...} }` response envelope server-side; structured fallback reports also pass through the sanitizer.
- Normalize known frontend response forms and return an actionable error when the backend/frontend response contract does not match.

## Tests performed

### Node.js regression tests — PASS (11 assertions)
Run with:

```bash
node tests/test_diagnostics_serialization.js
```

Checks include:
1. Nested Date -> ISO string.
2. Date inside arrays -> ISO string.
3. Non-finite number -> null.
4. Undefined properties omitted.
5. Circular references handled.
6. SystemErrors DateTime normalized before RPC response.
7. Timestamp remains parseable.
8. Canonical response envelope accepted.
9. Legacy direct health object accepted.
10. JSON-string envelope accepted.
11. Invalid response produces an actionable contract error.

### Static checks — PASS
- `Code.gs`, `client.html`, and `styles.html` pass Node.js syntax parsing.
- Backend/client version and build signatures match: `26.52.5` / `26.52.5_DIAGNOSTICS_RPC_SERIALIZATION_FIX-01`.
- 539 backend function declarations; no duplicate names.
- 200 backend API declarations.
- 166 literal frontend RPC names detected; all have matching backend declarations.
- 135 static IDs in `index.html`; no duplicates.
- Initial Supabase schema and migration remain unchanged.
- No production data paths redirected; no Supabase write methods added.
- Both ZIP archives pass integrity verification; SHA-256 manifests verified.

## Not tested
- Live Apps Script Diagnostics execution using the user's Script Properties and spreadsheet.
- Live Supabase connectivity from the deployed web app.
- Browser/mobile end-to-end tests.
- Production data migration or Supabase writes (not implemented).

## Deployment acceptance
1. Replace all four application files together from the v26.52.5 deployment ZIP.
2. Save and deploy a new Apps Script Web App version.
3. Open the new deployment URL and confirm the visible server/client build signature is v26.52.5.
4. Sign in as ADMIN and run System Diagnostics.
5. Confirm the report opens and includes `Supabase database connectivity`.
6. Confirm the Recent application errors section renders timestamps.
7. Confirm login, Dashboard, attendance, referee, finance, community and merchandise workflows remain on Google Sheets.

## Safety
No member, attendance, payment, finance, match, EXP/ELO or merchandise records are written by this patch. Supabase remains a read-only connectivity probe only.
