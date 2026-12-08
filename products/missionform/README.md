# MissionForm in Studio OS

Studio OS tracks MissionForm (Ministry Knowledge and Ministry Playbook) as its own product workspace, key **MF**, beside Studio OS's own workspace (SOS). The MissionForm product code does **not** live here; it gets its own repository (founder decision F-02). This folder holds the plan and the evidence Studio OS needs to manage the build.

Authority: MissionForm Commercial Product Development Directive 001 and Founder Authorization 001 (approved). Constraint carried into every task: no real church systems, no real personal information, no expenses and no production infrastructure without explicit founder authorization.

| File | What it is |
|---|---|
| `plan.json` | Releases P0–P2 and Later, 35 executable tasks with estimates, dependencies, security flags and acceptance criteria. Source of truth for the MF workspace. |
| `schema-draft.sql` | Proposed core schema for the product (not a migration). |
| `schema-check.sql` | Two fictional churches; proves cross-church read, insert, update and delete fail and approved knowledge is immutable. |
| `PLANNING_CENTER_CAPABILITIES.md` | Capability matrix: verified, secondary and to-verify. |
| `../../scripts/build-missionform.mjs` | Validates the plan (no duplicates, dangling deps or cycles) and writes `supabase/bootstrap/missionform.sql`. |

## Commands

```bash
node scripts/build-missionform.mjs                                   # regenerate the MF bootstrap
psql "$URL/studio_dev" -v ON_ERROR_STOP=1 -f supabase/bootstrap/missionform.sql   # load into Studio OS (idempotent)

# check the draft schema on a scratch database
psql "$URL/postgres" -c "create database mf_draft"
psql "$URL/mf_draft" -v ON_ERROR_STOP=1 -f supabase/local/000_supabase_shim.sql \
  -f products/missionform/schema-draft.sql -f products/missionform/schema-check.sql
```

The MF bootstrap is not yet wired into `deploy-db.mjs`; loading it into the hosted environment waits for founder review of this branch.
