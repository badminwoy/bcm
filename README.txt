BADMINWOY v26.54.0 — CONTROLLED MEMBERS MIGRATION

Deploy the matching Code.gs, index.html, client.html, and styles.html from the same release ZIP.
Google Sheets remains the production source of truth. This release adds an ADMIN-only migration engine to copy Members into the existing Supabase public.members table in batches of up to 25 rows. A verified pre-migration Google Drive backup is mandatory. Every batch is idempotent, field-verified, and count-verified. No live import is performed automatically.

Read DEPLOYMENT.md and MEMBERS_MIGRATION_RUNBOOK.md before deployment or import. Do not rerun database/schema.sql. Never put Supabase secrets in GitHub or frontend files.
