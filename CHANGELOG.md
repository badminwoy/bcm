# Changelog — BADMINWOY v26.52.5

## v26.52.5 — Diagnostics RPC Serialization Fix

### Confirmed source issue addressed
The System Diagnostics report included `DateTime` values read from the `SystemErrors` sheet using `getValues()`. The logger stores these cells as JavaScript `Date` values. Returning raw Date objects inside a `google.script.run` response is not a safe Apps Script RPC contract and can result in a response that the browser cannot consume reliably.

### Changes
- Converts `SystemErrors.DateTime` values to ISO 8601 strings before adding them to recent error rows.
- Adds a Diagnostics-only recursive RPC sanitizer: Date objects become ISO strings; undefined/function properties are omitted; non-finite numbers become null; circular references are safely marked.
- Validates the backend health-report envelope before returning it.
- Applies the same RPC-safe conversion to the structured fallback report.
- Adds frontend response normalization for the canonical `{ success: true, health }` envelope, direct legacy health objects, and JSON-string envelopes.
- Replaces the generic invalid-report message with a response-contract diagnostic that reports received field names without exposing credentials.
- Adds a Node.js regression test for Date serialization and frontend contract handling.

### Preserved
- Supabase connection probe remains Admin-gated and read-only (`GET /rest/v1/members?select=id&limit=0`).
- Google Sheets remains the production data source.
- No Supabase writes, data migration, SQL schema changes, member/attendance/payment changes, or scoring/finance changes.
- Existing v26.52.4 behavior and database foundation remain the baseline.

### Files changed
- `Code.gs`
- `client.html`
- `index.html` (release pairing marker)
- `tests/test_diagnostics_serialization.js` (new)
- Release documentation and checksums
