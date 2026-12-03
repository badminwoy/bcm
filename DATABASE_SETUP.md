# BADMINWOY Database Setup (GitHub + Supabase)

## Important: GitHub is not the database host

GitHub stores the BADMINWOY source code and the SQL migration files. It does not provide a PostgreSQL database for the application. This repository uses **Supabase PostgreSQL** as the proposed external database host.

This package creates the database structure only. It does **not** connect the current BADMINWOY v26.52.3 application to Supabase, and it does not copy any Google Sheets data. Until a separate backend migration is implemented and deployed, the live application continues to use Google Apps Script + Google Sheets + Google Drive.

## What the SQL creates

- 57 tables discovered in the v26.52.3 `Code.gs` source: 20 core tabs and 37 lazily-created module tables.
- One extra generated UUID `id` primary key per table.
- Original Google Sheets field names retained (for easier CSV mapping); PostgreSQL table names use lowercase snake_case.
- Source columns are `TEXT` in this first compatibility schema. Do not treat that as the final normalized data model.
- RLS is enabled on every table. `anon` and `authenticated` have no table grants or public policies. A future trusted backend must authorize users and use the secret server-side only.
- No live production data is included.

See [`DATABASE_SCHEMA.md`](DATABASE_SCHEMA.md) for the full table/column inventory.

## Step 1 — Create a Supabase project

1. Open https://supabase.com/dashboard and sign in.
2. Click **New project**.
3. Choose or create an organization.
4. Set the project name, e.g. `badminwoy-dev` for testing. Create a separate project for production later.
5. Set and safely store a strong database password. Do not put it in GitHub.
6. Choose the nearest available region for your club users (Singapore is a sensible first choice when it is offered).
7. Create the project and wait for its database to finish provisioning.

## Step 2 — Create the tables

1. In the Supabase project, open **SQL Editor**.
2. Choose **New query**.
3. Open this repository file: `database/schema.sql`.
4. Copy the entire SQL file into the query editor.
5. Click **Run**.
6. Open **Table Editor**. You should see the 57 BADMINWOY tables.
7. Run `database/verify_schema.sql` in SQL Editor to confirm table count and RLS status.

The script uses `CREATE TABLE IF NOT EXISTS` and does not drop or delete existing tables. Run it first in a new development project. Do not casually rerun a schema edited by hand over a live production database; use versioned migrations.

## Step 3 — Add these files to GitHub

Upload the following paths into the root of the existing BADMINWOY repository (preserve the folders):

```text
database/
  schema.sql
  verify_schema.sql
supabase/
  migrations/
    20261203173700_initial_badminwoy_schema.sql
DATABASE_SCHEMA.md
DATABASE_SETUP.md
```

Keep the existing four application files (`Code.gs`, `index.html`, `client.html`, `styles.html`) unchanged in this schema-only step. Commit with:

`Add Supabase PostgreSQL schema foundation (57 tables)`

## Step 4 — Locate the connection details (do not connect yet)

1. In Supabase, open the project **Connect** dialog or **Settings → API Keys**.
2. Copy the **Project URL**.
3. Note the **Publishable key** (`sb_publishable_...`) for a browser client only after a complete RLS policy/auth design exists.
4. A **Secret key** (`sb_secret_...`) is for trusted server-side code only. Never put it in `index.html`, `client.html`, a public GitHub commit, or a browser bundle.
5. Do not paste credentials into this chat. Keep them in a secure server-side secret store.

Supabase currently recommends publishable/secret keys; legacy `anon` and `service_role` API keys are being phased out. See the official API-key guide linked below.

## Step 5 — Do not switch the app yet

The current source is still a Google Apps Script application. It directly calls spreadsheet services and uses Script Properties, CacheService, LockService, and DriveApp. Creating SQL tables does not rewrite those dependencies.

A separate, regression-safe backend migration is required before the app can use Supabase. That work must include:

1. Database access adapter for reads, inserts, updates, deletes, and transactions/idempotency.
2. Authentication and role enforcement equivalent to current ADMIN/MEMBER behavior.
3. Replacement of direct `SpreadsheetApp` paths and diagnostics.
4. A reviewed migration of 57 sheets, including duplicate/orphan detection and date/number normalization.
5. File migration plan for Google Drive attachments and product images.
6. RLS policy tests proving members cannot read or change other members' private/financial data.
7. Parallel test against a copy of production data before any cutover.

Until those steps pass, Google Sheets remains the source of truth and Supabase tables should remain empty test tables.

## Step 6 — Safe data migration later

When the backend migration is ready:

- Export each existing Google Sheets tab as CSV and import into the matching Supabase table (e.g. `Members` → `members`).
- The CSV headers match the original source columns; Supabase tables add an independent generated `id` column.
- First test with a copy, not the live production spreadsheet.
- Exclude `Members.PIN` unless every value has been verified to be a secure existing hash. Never export raw PINs.
- Exclude secret values in `Settings`, especially setup keys and API credentials.
- Compare row counts, IDs, totals, payments, match results, attendance, and EXP/ELO outputs before cutover.

## Official Supabase references

- [Create and manage tables](https://supabase.com/docs/guides/database/tables)
- [Row Level Security](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [API keys](https://supabase.com/docs/guides/getting-started/api-keys)
- [Securing the Data API](https://supabase.com/docs/guides/api/securing-your-api)
- [Database connection methods](https://supabase.com/docs/guides/database/connecting-to-postgres)
