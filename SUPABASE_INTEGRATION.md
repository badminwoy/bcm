# BADMINWOY — Supabase Integration

Release: **v26.53.0 — SUPABASE MEMBERS SHADOW READ**  
Build: `26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01`

## Current state

The user confirmed the v26.52.5 Diagnostics repair is deployed and the prior Supabase connectivity probe returned `PASS | HTTP: 200`. The 57-table PostgreSQL schema is prepared. This release advances from connectivity-only verification to a **count-only shadow read for Members**.

Google Sheets remains the active production source of truth. Login, role validation, all application reads/writes, attendance, matches, EXP/ELO, finance, chat, merchandise, and other workflows continue to use the existing Google Sheets backend.

## Shadow-read behavior

The new Admin Diagnostics check sends this fixed request from Apps Script:

```http
GET /rest/v1/members?select=id&limit=0
Prefer: count=exact
```

The response is used only to parse the numeric total from the `Content-Range` response header. The request uses `limit=0`, and the release asserts `rowsReturned: 0`. No member row values, identifiers, names, emails, phones, PINs, or profile data are retrieved or returned to the browser.

The server compares:

- Google Sheets: the number of non-empty rows in `Members` with a non-empty `MemberID`.
- Supabase: the exact `public.members` row count reported by PostgREST.

### Result interpretation

| Status | Meaning |
|---|---|
| `INFO` | Sheets contains members but Supabase is empty. This is expected before migration. |
| `PASS` | The two row counts match. This is count-only validation, not field-level parity. |
| `WARNING` | Counts differ, or exact count metadata was unavailable. Investigate before migration/cutover. |
| `FAIL` | Supabase denied access, the table/API resource is missing, or configuration is invalid. |
| `SKIPPED` | The Sheets member count or required Supabase configuration could not be checked. |

A matching count does **not** prove that records or field values match. Do not cut over based on this check alone.

## Credentials

Store credentials only in Apps Script Script Properties:

| Property | Value |
|---|---|
| `SUPABASE_URL` | Exact `https://<project-ref>.supabase.co` URL |
| `SUPABASE_SECRET_KEY` | Supabase server-side Secret Key beginning `sb_secret_` (or supported legacy `service_role` JWT) |

Never put the secret key in source, frontend code, SQL, GitHub, logs, browser storage, or chat. The server adapter uses it only inside Admin-gated Diagnostics. Supabase Secret Keys bypass RLS; this privileged key must remain server-side.

## OAuth authorization

`UrlFetchApp` requires `https://www.googleapis.com/auth/script.external_request`. Apps Script normally detects this automatically. If `appsscript.json` contains an explicit `oauthScopes` list, add this scope without removing any existing scopes. The user has already authorized a connection probe in the preceding release; keep that permission.

## Safety boundaries

- Supabase is read-only in this release.
- Only the fixed `members` table/count query is allowed by the new shadow-read function.
- The request uses `limit=0` and consumes count metadata only.
- No `POST`, `PATCH`, `PUT`, or `DELETE` operation is added.
- No data migration or DDL/schema modification is performed.
- Google Sheets remains the active production source.
- Count mismatch is a warning, not a trigger for automatic repair.

## Next migration gates

1. Validate count-only shadow read in the live deployed Apps Script project.
2. Design a separate, explicit export/import process with dry-run, resumability, checksums and backup.
3. Add field-level reconciliation using server-side comparisons without returning personal data to clients.
4. Design least-privilege end-user authorization and RLS policies before any client-facing access.
5. Migrate one module at a time behind server-side feature flags.
6. Only introduce writes after idempotency, rollback and full regression gates are approved.
