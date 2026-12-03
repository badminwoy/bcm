# BADMINWOY — Supabase Integration (Phase 1)

Release: **v26.52.5 — DIAGNOSTICS RPC SERIALIZATION FIX**  
Build: `26.52.5_DIAGNOSTICS_RPC_SERIALIZATION_FIX-01`

## Current state
Supabase PostgreSQL contains the prepared 57-table schema (the user reports schema verification succeeded). BADMINWOY adds an Admin-only, server-side, read-only connectivity probe. Google Sheets remains the active production data source. No app records are copied or written to Supabase.

## Script Properties
In the Apps Script project that runs the Web App:

| Property | Value |
|---|---|
| `SUPABASE_URL` | Exact project URL, e.g. `https://<project-ref>.supabase.co` |
| `SUPABASE_SECRET_KEY` | Server-side Supabase Secret Key beginning `sb_secret_` |

A legacy JWT key is accepted only when the payload role is `service_role`. Never put the secret key in HTML, source code, SQL, repository files, browser local storage, or chat.

## v26.52.5 Diagnostics repair
The SystemErrors sheet stores DateTime values as Date objects. The prior Diagnostics response included raw dates from `getValues()` in `recentErrorRows`. This release converts those to ISO strings and applies a recursive RPC-safe sanitizer to the entire Diagnostics response. Frontend response normalization now handles the canonical envelope and supported legacy response forms and gives a useful contract-mismatch message.

## Read-only connection probe
The check is named **Supabase database connectivity** and calls only:

```http
GET /rest/v1/members?select=id&limit=0
```

- PASS: Supabase Data API returns HTTP 200.
- SKIPPED: required Script Properties are not configured.
- FAIL: invalid URL/key, access failure, missing resource or unexpected HTTP result.
- WARNING: transient service/rate-limit/network problem.

This probe requests zero member rows. PASS confirms only that the configured server key can reach the `public.members` endpoint. It does not prove full schema parity, end-user RLS design, or data migration.

## OAuth authorization
`UrlFetchApp` requires `https://www.googleapis.com/auth/script.external_request`. Apps Script normally detects this scope. If the project uses an explicit `oauthScopes` list in `appsscript.json`, add this scope without removing existing scopes. Run `supabaseReadOnlyConnectionCheck_` once from the Apps Script editor as the project owner if an authorization prompt is required.

## Security and source of truth
The Supabase Secret Key is privileged and bypasses RLS. It stays in Apps Script Script Properties and is used only inside the server-side Admin-gated diagnostics flow. Google Sheets remains the active production source. There is no Supabase INSERT, UPDATE or DELETE path in this release.

## Next stages (not included)
1. Per-module database access layer and table allowlist.
2. User-scoped RLS policies and least-privilege member access.
3. Resumable export/import with key, count and checksum reconciliation.
4. Shadow reads and parity checks.
5. One-module-at-a-time rollout behind server-side feature flags.
6. Idempotent write design and full end-to-end regression.
