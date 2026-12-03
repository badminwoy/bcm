# BADMINWOY v26.52.4 Deployment

## Source pairing

Deploy these files from the same release:

- `Code.gs`
- `index.html`
- `client.html`
- `styles.html`

The `styles.html` file is unchanged from v26.52.3 but remains part of the complete source pairing. Do not mix application files from different releases.

## Script Properties

In the Apps Script project that runs the Web App, configure:

- `SUPABASE_URL` = Supabase project URL (`https://<project-ref>.supabase.co`)
- `SUPABASE_SECRET_KEY` = Supabase Secret Key beginning `sb_secret_`

A legacy JWT key is supported only if it is a `service_role` token. Never store secrets in source files or repository commits. See `SUPABASE_INTEGRATION.md`.

## Deployment sequence

1. Preserve the current deployed version as rollback.
2. Replace the four source files together.
3. Save the project and verify Script Properties.
4. Deploy as a new Web App version, retaining the existing execute-as and access settings.
5. Sign in as ADMIN and run System Diagnostics.
6. Confirm **Supabase database connectivity** returns the expected result.
7. Run existing core workflows to confirm Google Sheets remains unchanged.

## Scope warning

v26.52.4 adds a read-only Supabase connection probe only. All operational application data continues to use Google Sheets. Do not rerun the database schema migration, import production data, or disable Google Sheets as part of this release.
