# Studio OS — instructions for engineering agents

Studio OS is the operating system for a custom software studio. It also manages its own development: the backlog, tasks, assignments and evidence for Studio OS live inside Studio OS (workspace key `SOS`).

## Read first

- `docs/MASTER_SPECIFICATION.md` — the authoritative product vision, verbatim. Never edit it.
- `docs/AMENDMENTS.md` — approved amendments. Add new ones here; never rewrite old ones.
- `docs/DECISIONS.md` — decision log. A decision changes only through a new entry that supersedes it.
- `docs/BACKLOG.md` — generated; regenerate with `npm run backlog`, never edit by hand.

## Rules that don't bend

- The database is the security boundary. Every table has row-level security, and every new table gets a test in `tests/db/` proving cross-organization reads, writes and deletes fail.
- Never edit an applied migration. Add a new numbered file in `supabase/migrations/`.
- Customers never see internal products, tasks, knowledge, assignments, prompts, margins or AI records.
- Approved knowledge revisions, approvals, assignments and verified evidence are immutable. New facts are new rows.
- A task is Accepted only with verified evidence and founder acceptance (MFA session). An agent's report is unverified evidence, never completion.
- No secrets in code, tests, logs, prompts or commits. No paid services without founder approval (D-13).
- Branding is configuration (D-28). Never hardcode the studio name.
- Don't claim tests passed unless you ran them. Paste real output.

## Commands

- `npm run db:reset` — rebuild the local dev database (shim, migrations, seed).
- `npm run test:db` — rebuild the test database and run the policy and integrity tests.
- `npm run backlog` — regenerate the backlog and seed from the docs.

Local Postgres: `postgresql://studio:studio@localhost:5432/studio_dev`. `supabase/local/000_supabase_shim.sql` recreates the parts of Supabase the migrations use; it is never applied to a real Supabase project.
