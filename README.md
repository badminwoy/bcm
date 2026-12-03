# BADMINWOY — v26.52.3

**Community & Navigation Refinement — GitHub Database Foundation**  
Build signature: `26.52.3_COMMUNITY_NAV-01`

BADMINWOY is a badminton club management application built with Google Apps Script, Google Sheets, Google Drive, and an HTML/CSS/JavaScript frontend.

This repository package contains the unchanged BADMINWOY application source **v26.52.3** plus a Supabase/PostgreSQL database schema foundation. The schema package is not a new application runtime build and does not connect the app to Supabase yet.

## What's included in v26.52.3

- Admin-only post type selection in **Share a club update**: `Regular Post` and `ADMIN ANNOUNCEMENT`.
- Server-side authorization for announcements; Members cannot publish an announcement by forging a client request.
- Non-destructive `PostType` header extension for `ClubFeedPosts`; legacy rows without a type remain regular posts.
- Announcement badges on supported Club Feed cards and post details.
- Sticky desktop sidebar with an independently scrollable navigation list.
- Full-width Community content aligned with the page-title frame.
- Removal of the My Profile Timeline tab and panel; About is the default tab.
- Restored initial post-login hydration spinner rotation and progress-bar shimmer, with reduced-motion support.
- Retains the Diagnostics/Merchandise hardening from v26.52.1 and motion improvements from v26.52.2.

See [CHANGELOG.md](CHANGELOG.md), [BUILD_REPORT.json](BUILD_REPORT.json), and [QA_REPORT.md](QA_REPORT.md) for implementation and verification details.

## Database foundation (new)

The `database/` and `supabase/migrations/` folders contain a schema-only PostgreSQL setup for 57 tables identified in `Code.gs`. The source app still runs on Google Apps Script + Google Sheets. Supabase is a separate database host; GitHub stores the schema files but is not a database server.

Start with [DATABASE_SETUP.md](DATABASE_SETUP.md), review [DATABASE_SCHEMA.md](DATABASE_SCHEMA.md), then run `database/schema.sql` in a Supabase SQL Editor. Do not switch the app or migrate production data until the backend adapter, authentication, RLS policies, data migration, and regression tests are implemented.

## Repository structure

```text
.
├── Code.gs
├── index.html
├── client.html
├── styles.html
├── BUILD_REPORT.json
├── CHANGELOG.md
├── QA_REPORT.md
├── README.md
├── README.txt
├── DEPLOYMENT.md
├── SECURITY.md
├── ROLLBACK.md
├── DATABASE_SETUP.md
├── DATABASE_SCHEMA.md
├── DATABASE_BUILD_REPORT.json
├── REPOSITORY_SHA256SUMS.txt
├── database/
│   ├── schema.sql
│   └── verify_schema.sql
├── supabase/
│   └── migrations/
│       └── 20261203173700_initial_badminwoy_schema.sql
├── SHA256SUMS.txt
├── GITHUB_SHA256SUMS.txt
├── .gitignore
└── .gitattributes
```

## Source and deployment notes

The four application source files must be deployed together:

- `Code.gs`
- `index.html`
- `client.html`
- `styles.html`

This package does **not** contain `appsscript.json`, a `.clasp.json` project binding, or `.clasprc.json` authentication data. The original v26.52.3 release bundle did not include an Apps Script manifest. Do not invent a manifest: obtain the actual manifest from the existing Apps Script project if you use `clasp`.

For deployment instructions, see [DEPLOYMENT.md](DEPLOYMENT.md).

## QA status

Static syntax, API-pairing, duplicate-ID, mocked authorization, CSS parsing, and archive/hash checks are recorded in [QA_REPORT.md](QA_REPORT.md). Live Apps Script deployment, real spreadsheet writes, browser visual checks, and full desktop/mobile regression remain deployment acceptance tasks; they are **not** claimed as completed.

## Security

Do not commit API keys, OAuth credentials, Apps Script authentication files, production spreadsheet exports, member data, or private deployment configuration. See [SECURITY.md](SECURITY.md).

## License

No license is included because no license was supplied with the source release. Add a license only after the repository owner has decided the intended reuse and distribution terms.
