# Changelog — BADMINWOY v26.52.4

## v26.52.4 — SUPABASE READ-ONLY BACKEND ADAPTER

- Adds server-side config loading from `SUPABASE_URL` and `SUPABASE_SECRET_KEY` Script Properties.
- Validates the Supabase project URL and permits only `sb_secret_` or legacy `service_role` keys.
- Adds a read-only GET adapter and a zero-row `public.members` connectivity probe.
- Adds Supabase connectivity status to Admin System Diagnostics with PASS, WARNING, FAIL and SKIPPED handling.
- Keeps the secret key in the Apps Script server runtime; it is never returned to the frontend or logged.
- Keeps all app data operations on Google Sheets. No Supabase writes, data import, API rerouting, authentication migration, or schema changes.

---

# Changelog — BADMINWOY v26.52.3

## Community & Navigation Refinement

### Added
- Admin-only `Post Type` selector in the Share a club update composer with `Regular Post` and `ADMIN ANNOUNCEMENT` options.
- Backend authorization for `ADMIN ANNOUNCEMENT`; non-admin attempts are rejected even if a client request is forged.
- `PostType` field in `ClubFeedPosts`, appended via the existing non-destructive sheet-header helper. Existing/legacy posts with an empty type remain ordinary posts.
- Visible `ADMIN ANNOUNCEMENT` badge on Club Feed cards shared across dashboard, Community and full-feed views.
- Sticky desktop sidebar that remains in view while the document scrolls; long navigation lists retain their own scroll area.
- Full-width Community hub, composer, toolbar, metadata and Club Feed timeline, aligned with the page-title content frame.
- Rotating spinner and progress-bar shimmer during initial post-login data hydration.

### Changed
- My Profile no longer includes the Timeline tab/panel. About is now the first and default tab. The profile wall preload is no longer initiated from My Profile.

### Preserved
- The legacy `apiCreateClubFeedPostWithMedia(message, attachmentIds, youtubeUrl, token)` contract is unchanged and continues to create Regular Posts. The new typed API has a new versioned endpoint.
- Existing post, comment, reaction, save, photo, video and sharing data are not deleted.
- Existing Community chat, Stories and Kudos panels remain unchanged.
- Mobile bottom navigation and mobile sidebar behavior remain unchanged.
- Existing v26.52.1 diagnostics, merchandise routing and write hardening; v26.52.2 motion design.
- No changes to scoring, attendance, EXP/ELO, finance calculations, authentication or member permission rules beyond announcement publishing.

### Implementation notes
- Source is based directly on v26.52.2.
- New spreadsheet field is appended only when absent; existing headers/data are not rewritten.
- Progress shimmer and rotation respect `prefers-reduced-motion`; functional progress updates remain active.
- Deploy the four application source files together.


## Repository database foundation (schema package; app remains v26.52.3)

- Added a PostgreSQL/Supabase schema for all 57 tables identified in the actual v26.52.3 backend source.
- Preserved original Google Sheets field names, adding a generated UUID row key and using compatibility-first TEXT source columns.
- Enabled RLS and revoked browser-role grants by default; no public policies are created.
- Added schema inventory, verification SQL, Supabase setup guide, and a versioned Supabase migration.
- No production data was exported, and the existing Apps Script application is not connected to Supabase by this schema-only package.
