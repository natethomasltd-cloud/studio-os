# Studio OS

The operating system for a custom software studio: sales, discovery, delivery and maintenance, plus the studio's own product development. Studio OS manages its own build from release S1 on.

Engineering agents: start with `CLAUDE.md`.

## Run it locally

Needs Node 22 and PostgreSQL 16.

```bash
npm install
cp .env.example .env.local          # then set SESSION_SECRET to a long random string
npm run db:reset                    # builds studio_dev: Supabase shim, migrations, seed
npm run dev                         # http://localhost:3000, sign in as a synthetic user
```

## Checks

```bash
npm run test:db                     # 24 policy and integrity tests against a fresh studio_test database
scripts/e2e.sh http://localhost:3000   # resets dev data, then the browser walkthrough (needs Chrome and a running dev server)
npm run typecheck && npm run build
```

## Where things are

| Path | What |
| --- | --- |
| `docs/` | Master spec (verbatim), amendments, decision log, generated backlog |
| `backlog/` | Generated backlog JSON and the hand-written S1 build plan |
| `supabase/migrations/` | Schema and row-level security. Never edit an applied migration |
| `supabase/seed.sql` | Dev and staging seed (synthetic users, Ridgeline Waste demo) |
| `supabase/bootstrap/product.sql` | Production bootstrap: product, backlog, agents, templates, knowledge. No synthetic users |
| `prompts/templates/` | Assignment templates per recipient |
| `src/lib/db.ts` | The only way to query: every statement runs as the signed-in user |
| `tests/db/`, `tests/e2e/` | Policy tests and the browser walkthrough |
