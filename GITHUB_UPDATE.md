# Updating the BADMINWOY GitHub Repository

1. Extract `BADMINWOY_v26.53.0_GITHUB_REPOSITORY.zip`.
2. Copy the contents of the extracted project folder into the local `bcm` repository folder used by GitHub Desktop.
3. Replace same-named files and merge the `tests/`, `database/` and `supabase/` folders. Do not create a nested project folder inside `bcm`.
4. Open GitHub Desktop and inspect the Changes tab.
5. Use commit summary: `Release v26.53.0 — Supabase Members Shadow Read`.
6. Commit to `main`, then click Push origin.
7. Confirm the GitHub website shows the `26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01` build in `Code.gs` and `client.html`.

Never commit `.clasp.json`, `.clasprc.json`, `.env`, Supabase Secret Keys, or production data exports. The `.gitignore` in this bundle excludes common local credential and export files.
