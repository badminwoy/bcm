# BADMINWOY v26.54.0 — Controlled Members Migration

## Summary
Introduces an ADMIN-only, explicitly confirmed, resumable Members import from the existing Google Sheets source into the already-created Supabase `public.members` table. Google Sheets remains the production source of truth. No automatic cutover is included.

## Changes
- Adds a controlled migration checkpoint stored in Apps Script Script Properties; it contains run metadata, progress, a keyed source fingerprint, and a reference to a verified Google Drive backup, not member rows or PIN values.
- Requires the exact confirmation phrase `IMPORT MEMBERS` to initialize a run.
- Creates and integrity-verifies a fresh pre-migration Google Drive backup before initializing the checkpoint or writing any Supabase rows.
- Verifies that both the live Members sheet and the immutable backup snapshot match the approved HMAC-SHA256 source fingerprint.
- Uses the verified backup as the import source for each batch; the live Members sheet is rechecked before every batch.
- Imports at most 25 members per explicit Admin action.
- Uses a deterministic UUID in the existing `public.members.id` primary key and PostgREST `on_conflict=id` upserts so an uncertain retry cannot create duplicate rows.
- Reads every imported row back from Supabase and compares all 16 stored fields (`id` plus the 15 Members fields) before advancing the checkpoint.
- Verifies the exact Supabase row count after every batch.
- Supports retry/resume for retryable network, verification, connectivity, and count states. Source, snapshot, schema, or checkpoint integrity failures pause the run for manual reconciliation.
- Preserves valid existing `HMACSHA256` and legacy `SHA256` hashes. Legacy six-digit plaintext PINs are re-hashed server-side with the existing application pepper and a stable per-run salt; no plaintext PIN is returned to the browser or logged.
- Preserves the pre-migration backup in backup rotation as the run's audit/rollback reference.
- Extends preflight to block duplicate canonical headers, unmapped source fields, and non-empty cells under blank headers.
- Preserves numeric MemberID/Phone display formatting and reports such cells for Admin review.
- Keeps login, member reads/writes, attendance, match, EXP/ELO, finance, Community, merchandise, and all other application modules on their existing Google Sheets path.

## Safety boundaries
- This release does not switch production reads to Supabase.
- Preview and status calls are read-only.
- Starting a migration only creates a verified backup and checkpoint; it does not import rows.
- Each import batch requires a separate explicit Admin click.
- No schema SQL or database migration is required for this release.
- No live production migration was executed while preparing this release.
