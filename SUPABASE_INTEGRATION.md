# BADMINWOY — Supabase Integration (Phase 1)

Release: **v26.52.4 — SUPABASE READ-ONLY BACKEND ADAPTER**  
Build: `26.52.4_SUPABASE_READONLY_ADAPTER-01`

## Current state

The Supabase PostgreSQL schema was prepared separately and the user reports that `verify_schema.sql` returned **57 tables** and **57 tables with RLS enabled**. This application release adds a server-side connectivity adapter and an Admin-only Diagnostics probe.

**Google Sheets remains the active production data source.** No existing API has been redirected to Supabase. No application data has been copied, inserted, updated, or deleted in Supabase by this release.

## Required Apps Script Script Properties

In the exact Google Apps Script project used to deploy BADMINWOY, open **Project Settings → Script Properties** and confirm these exact property names:

| Property | Value |
|---|---|
| `SUPABASE_URL` | The project URL, e.g. `https://<project-ref>.supabase.co` |
| `SUPABASE_SECRET_KEY` | A server-side Supabase Secret Key beginning `sb_secret_` |

A legacy JWT key is accepted only when its payload role is `service_role`. Publishable/anon keys are rejected. Do not add either value to `.gs`, HTML, SQL, Markdown, GitHub Actions, or any repository file.

## Deploy the adapter

1. Keep the v26.52.3 deployed version available as rollback.
2. In the existing Apps Script project, replace `Code.gs` and `client.html` with the matching v26.52.4 files. Replace `index.html` as well to keep the release pairing comment current. `styles.html` is unchanged, but keep the existing matching file in the project.
3. Save the Apps Script project.
4. Confirm Script Properties exist in this same Apps Script project and have the exact names above. Never paste the secret into the browser or chat.
5. Deploy as a **new Web App version** using the same execution identity and access policy as the current stable deployment. Do not overwrite or delete the rollback deployment.
6. If Apps Script asks for external-request permission, keep the existing manifest scopes and add `https://www.googleapis.com/auth/script.external_request` to its `oauthScopes` list if the project uses an explicit scope list. Do not replace the manifest with a fabricated one.
7. From the Apps Script editor, run `supabaseReadOnlyConnectionCheck_` once as the project owner and complete any authorization prompt. This helper returns only a safe status summary.
8. Sign in using an ADMIN account and open **Admin Panel → System Diagnostics** (or the existing System Diagnostics location in the app) and run Diagnostics.

## Expected diagnostic result

The new check is named **Supabase database connectivity** and is categorized as **External database**.

- `PASS`: HTTP 200 from `GET /rest/v1/members?select=id&limit=0`.
- `SKIPPED`: one or both Script Properties are absent.
- `FAIL`: invalid URL/key, authentication/permission failure, missing `public.members`, or unexpected HTTP response.
- `WARNING`: transient rate limit, Supabase 5xx, or a network/UrlFetch failure.

The request has a 20-second timeout and sets `limit=0`, so it requests zero member rows. A `PASS` proves that the configured key can reach the Supabase Data API and that `public.members` is accessible. It does **not** prove all 57 tables match the schema, that RLS policies are suitable for end users, or that application data has migrated.

## Security model

The Supabase secret key maps to the privileged `service_role` and bypasses RLS. It is stored only in Script Properties and used only after BADMINWOY's server-side `requireAdmin_(token)` gate has authorized the Admin opening System Diagnostics. Never pass this key to the frontend. Do not expose endpoints that let a browser choose arbitrary tables or SQL.

The probe is read-only. This release intentionally has no Supabase write helper and no data-migration command. Existing user-specific authorization continues to be enforced by the current BADMINWOY backend and Google Sheets paths.

## Next integration stages — not included yet

1. Design a per-module repository/data-access layer and explicit allowlist for each table.
2. Define Supabase-side RLS policies and least-privilege roles for real member access; do not reuse the secret key for ordinary member requests.
3. Build a repeatable, resumable export/import with row counts, key checks, checksums, and a full rollback plan.
4. Shadow-read selected non-sensitive data and compare it to Google Sheets without changing the source of truth.
5. Add one module at a time behind a server-side feature flag, starting with a low-risk read-only module.
6. Add idempotent writes and concurrency tests before enabling any Supabase write path.
7. Reconcile all modules and complete end-to-end regression before considering production cutover.

## Rollback

If the new deployment has any issue, redeploy the prior v26.52.3 source pairing. Because v26.52.4 does not write to Supabase or redirect application APIs, rolling back the Apps Script source does not require database cleanup. Keep both Script Properties in place unless the administrator explicitly decides to remove them.
