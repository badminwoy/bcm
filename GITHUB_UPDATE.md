# Updating GitHub — BADMINWOY v26.54.0

1. Download and extract `BADMINWOY_v26.54.0_GITHUB_REPOSITORY.zip`.
2. Open the existing local `bcm` repository folder used by GitHub Desktop.
3. Copy the extracted bundle's contents into the repository root. Replace matching files, add the `tests/` updates and the new migration runbook, but do not replace/delete the local `.git` folder.
4. Confirm the four application files and the `database/`, `supabase/`, and `tests/` folders are at the repository root (not nested in an extra version folder).
5. In GitHub Desktop, inspect the Changes list. Do not commit local credentials, `.clasp.json`, `.env`, spreadsheet exports, or Drive backup files.
6. Commit summary: `Release v26.54.0 — Controlled Members Migration`.
7. Click **Commit to main**, then **Push origin**.
8. On GitHub.com, verify the latest commit and the release files are present.

The GitHub bundle contains source, schema, tests, and documentation only. It does not contain the user's production spreadsheet, Supabase secrets, member records, PINs, or Drive backup.
