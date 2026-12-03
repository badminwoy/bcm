# Rollback — BADMINWOY v26.52.4

Previous app baseline: **v26.52.3 COMMUNITY & NAVIGATION REFINEMENT**.

1. Open Apps Script → Deploy → Manage deployments.
2. Edit the existing test deployment and select the previous v26.52.3 version, or create a new deployment from the preserved v26.52.3 source files.
3. Confirm the frontend and backend pairing both show v26.52.3.
4. Verify login, Dashboard, Community, sessions, attendance, scoring and finance.

The v26.52.4 adapter performs only a zero-row GET probe and does not change Google Sheets or Supabase data. No data cleanup or SQL rollback is required. Supabase Script Properties can remain configured; the v26.52.3 code does not call the new adapter.
