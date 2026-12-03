# Members Migration Runbook — v26.54.0

## Scope
Copies eligible rows from the existing Google Sheets `Members` sheet into the already-created Supabase `public.members` table. It does not change the BADMINWOY login path or any application reads/writes. Google Sheets remains the production source of truth.

## Gate 1 — Deploy and preflight
1. Deploy all four matching application files from v26.54.0.
2. Log in as ADMIN.
3. Open **Admin Panel → System Health & Diagnostics → Members migration readiness**.
4. Click **Run dry-run preview**.
5. Review all blockers and warnings. Pay particular attention to:
   - Numeric MemberID or Phone cells and their displayed formatting.
   - Legacy plaintext PIN count and the availability of `BWY_PIN_PEPPER`.
   - Duplicate active username/email and duplicate MemberID groups.
   - Duplicate canonical headers, unknown columns, or values under blank headers.
   - Supabase `public.members` exact row count (must be zero for a first import).
6. Do not proceed unless the new v26.54.0 preview says READY and the displayed fingerprint is the one you intend to approve.

## Gate 2 — Initialize the run
1. Click **Start controlled Members import**.
2. Type exactly `IMPORT MEMBERS` when prompted.
3. The server creates a fresh integrity-verified Google Drive backup, verifies that both the live Members sheet and backup snapshot match the approved fingerprint, and writes a checkpoint to Script Properties.
4. At this point **zero Members rows have been imported**. The UI should state that the checkpoint is initialized and show the backup name/time.
5. If backup creation or fingerprint validation fails, no migration checkpoint is started and no Supabase rows are written.

## Gate 3 — Import one batch at a time
1. Click **Import next batch** once. Each request imports at most 25 rows.
2. The batch is read from the immutable verified Drive backup, not directly from the live sheet.
3. Before the batch, the backend checks the live source fingerprint, the backup snapshot fingerprint/schema, the checkpoint, and the current Supabase exact row count.
4. It upserts rows using deterministic UUID values in the existing `id` primary key (`on_conflict=id`).
5. It reads every row back and compares `id` plus all 15 Members fields. It then verifies the exact Supabase table count.
6. The checkpoint advances only after both checks pass.
7. Click again for the next batch. There is no automatic loop.

## Retry and pause behavior
- `PAUSED_RETRYABLE`: fix the underlying transient issue and use **Retry / Resume current batch**. The same deterministic IDs and PIN salts are reused.
- `PAUSED_CONNECTIVITY`: restore Supabase connectivity, refresh status, then retry.
- `PAUSED_VERIFY_FAILED`: inspect the target/read-back condition before retrying the same pending batch.
- `PAUSED_COUNT_MISMATCH`: stop and reconcile the Supabase target count; do not insert/delete rows manually.
- `PAUSED_SOURCE_CHANGED`: the live Members sheet no longer matches the approved fingerprint. Do not continue. Reconcile the source and migration checkpoint with an explicit recovery plan.
- `PAUSED_BACKUP_INVALID`: the snapshot failed its integrity/schema check. Do not continue or replace the snapshot manually.
- `PAUSED_SOURCE_INVALID` / `PAUSED_CHECKPOINT_INVALID`: do not start a second run. Escalate for manual reconciliation.

Do not delete checkpoint Script Properties or Supabase rows to “reset” a run. Do not launch a second migration while a checkpoint exists.

## Completion
`COMPLETED` means each imported batch passed exact field read-back and exact row-count verification. It does not mean the application has been cut over. Keep Google Sheets as the production source until a later release implements and passes independent authentication, data parity, role/RLS, finance, scoring, and full regression tests.

## Rollback
If the v26.54.0 application release causes issues, restore all four v26.53.1 source files and deploy a new rollback version. Google Sheets is unchanged and remains active. Do not delete any partial Supabase import or migration checkpoint; preserve them for reconciliation.
