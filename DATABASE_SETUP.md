# BADMINWOY Database Setup — Supabase PostgreSQL

## Current state

- The repository stores BADMINWOY source code and SQL files. GitHub itself is not a PostgreSQL database host.
- The Supabase project has been created and its owner reports that `verify_schema.sql` confirmed **57 tables** and **57 RLS-enabled tables**.
- v26.52.4 adds an Admin-only, read-only connectivity probe from Google Apps Script.
- Google Sheets remains the active application data source. No member, finance, match, attendance, merchandise, or community records have been moved to Supabase.

## What the schema contains

- 57 tables identified from the v26.52.3 `Code.gs` source: 20 core sheets and 37 lazily-created module tables.
- One generated UUID `id` primary key per table.
- Original Google Sheets field names are retained; PostgreSQL table names use lowercase snake_case.
- Source fields are `TEXT` as a compatibility-first migration foundation.
- RLS is enabled on all 57 tables. Browser roles have no table grants; `service_role` has server-only privileges.
- No production rows are included.

See [`DATABASE_SCHEMA.md`](DATABASE_SCHEMA.md) for the complete table and column inventory.

## Install the schema (already completed by the repository owner)

For a new development Supabase project only:

1. Open Supabase Dashboard → SQL Editor → New Query.
2. Copy the complete contents of `database/schema.sql`.
3. Run it.
4. Run `database/verify_schema.sql` and confirm the table and RLS counts.

The repository owner reports that this verification is already complete. **Do not rerun the initial schema or migration as part of the v26.52.4 adapter deployment.**

## Configure the v26.52.4 backend connection

In the same Google Apps Script project that hosts the BADMINWOY Web App, configure these exact Script Properties:

| Property | Value |
|---|---|
| `SUPABASE_URL` | `https://<project-ref>.supabase.co` |
| `SUPABASE_SECRET_KEY` | `sb_secret_...` server-side key |

The adapter also accepts a legacy JWT only if its decoded role is `service_role`. It deliberately rejects `sb_publishable_...` and `anon` keys.

Do not paste either credential into source files, HTML, GitHub, SQL, or this chat. Supabase secret keys bypass RLS. See [`SUPABASE_INTEGRATION.md`](SUPABASE_INTEGRATION.md) and [`SECURITY.md`](SECURITY.md).

## Deploy and test

1. Keep the v26.52.3 Apps Script deployment as rollback.
2. Replace `Code.gs`, `index.html`, `client.html`, and `styles.html` together with v26.52.4. The CSS file is unchanged but remains part of the release pairing.
3. Save and deploy a new Web App version using the existing execute-as identity and access rules.
4. Sign in as an ADMIN and open System Diagnostics.
5. Run Diagnostics and inspect **Supabase database connectivity**.

If Apps Script requires permission for external requests, run `supabaseReadOnlyConnectionCheck_` once from the Apps Script editor as the project owner and complete the authorization prompt. The function returns only a safe status summary and does not expose the key.

## What a PASS means — and does not mean

The probe sends `GET /rest/v1/members?select=id&limit=0`; it requests zero member rows and performs no writes. PASS confirms that Apps Script can reach the configured Supabase Data API with the configured privileged key and that `public.members` responds. It does not verify all 57 tables, member-specific RLS behavior, the schema's full type compatibility, or data parity.

## Migration work still required

Before any application module moves from Sheets to Supabase, implement and test:

1. A per-module data-access layer and table allowlist.
2. User-scoped authorization and RLS policies that do not rely on exposing the service key.
3. Explicit type normalization for dates, amounts, booleans and identifiers.
4. Resumable export/import with row counts, duplicate/orphan checks and checksums.
5. Restricted handling for `Members.PIN` and secret-bearing `Settings.Value` fields.
6. Google Drive asset migration planning where necessary.
7. Idempotent writes and concurrency tests.
8. Shadow reads and full regression on a copy before any production cutover.

Do not disable Google Sheets or enable Supabase writes until these tasks pass.

## Official references

- [Supabase API keys](https://supabase.com/docs/guides/getting-started/api-keys)
- [Supabase Data REST API](https://supabase.com/docs/guides/api)
- [Supabase Row Level Security](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [Securing the Data API](https://supabase.com/docs/guides/api/securing-your-api)
