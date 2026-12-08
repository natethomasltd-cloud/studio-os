-- MissionForm: PROPOSED core schema (draft for founder review). Not a migration and not applied to Studio OS.
-- When the product repository exists (MF-002), this becomes its first numbered migrations.
-- Principles: one database, every row carries church_id, row-level security on every table,
-- relational records for identity, permissions and history; JSON (jsonb) only for flexible content
-- and pathway definitions. Approved revisions and history are immutable. No scores anywhere.

create extension if not exists pgcrypto;

-- ── Tenancy ─────────────────────────────────────────────────────────────────
create table churches (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]{3,40}$'),
  name text not null,
  status text not null default 'implementing' check (status in ('implementing', 'live', 'suspended', 'terminated')),
  branding jsonb not null default '{}',            -- logo, colors, display name (configuration, never code)
  mission jsonb not null default '{}',             -- mission, vision, beliefs, values
  created_at timestamptz not null default now()
);
create table campuses (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  name text not null,
  archived_at timestamptz,
  unique (church_id, id)
);
create table ministries (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  name text not null,
  safeguarding boolean not null default false,     -- e.g. Next Gen: readiness needs safeguarding items complete
  archived_at timestamptz,
  unique (church_id, id)
);
create table teams (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  ministry_id uuid not null,
  campus_id uuid,
  name text not null,
  archived_at timestamptz,
  unique (church_id, id),
  foreign key (church_id, ministry_id) references ministries (church_id, id),
  foreign key (church_id, campus_id) references campuses (church_id, id)
);
create table serving_roles (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  team_id uuid not null,
  name text not null,
  archived_at timestamptz,
  unique (church_id, id),
  foreign key (church_id, team_id) references teams (church_id, id)
);

-- People: a login (auth user) may belong to several churches; a person record is per church.
create table people (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  user_id uuid,                                    -- auth user, null until invited and accepted
  display_name text not null,
  email text,                                      -- contact only; never a matching key for integrations
  archived_at timestamptz,
  unique (church_id, id),
  unique (church_id, user_id)
);
create table church_memberships (                  -- what a person may do, and where
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  person_id uuid not null,
  role text not null check (role in ('church_admin', 'staff', 'ministry_leader', 'mentor', 'volunteer')),
  ministry_id uuid,                                -- null = church-wide; otherwise scoped (contextual permission)
  campus_id uuid,
  granted_at timestamptz not null default now(),
  revoked_at timestamptz,
  foreign key (church_id, person_id) references people (church_id, id),
  foreign key (church_id, ministry_id) references ministries (church_id, id),
  foreign key (church_id, campus_id) references campuses (church_id, id)
);

-- ── Knowledge (the approved foundation) ───────────────────────────────────────
create table knowledge_records (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  ministry_id uuid,
  owner_person_id uuid,
  category text not null check (category in ('belief', 'culture', 'operational', 'safeguarding', 'emergency', 'reference')),
  title text not null,
  review_every interval,
  next_review_on date,
  archived_at timestamptz,
  unique (church_id, id),
  foreign key (church_id, ministry_id) references ministries (church_id, id),
  foreign key (church_id, owner_person_id) references people (church_id, id)
);
create table knowledge_revisions (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  record_id uuid not null,
  revision int not null,
  body jsonb not null,                             -- structured content, links, file and video references
  origin text not null check (origin in ('authored', 'starter', 'imported', 'ai_draft')),
  status text not null default 'draft' check (status in ('draft', 'in_review', 'approved', 'superseded', 'rejected')),
  effective_on date,
  approved_by uuid,
  approved_at timestamptz,
  unique (record_id, revision),
  unique (church_id, id),
  foreign key (church_id, record_id) references knowledge_records (church_id, id),
  check (status <> 'approved' or (approved_by is not null and approved_at is not null)),
  check (origin <> 'ai_draft' or status in ('draft', 'in_review', 'rejected') or approved_by is not null)
);

-- ── Templates and pathways (JSON definitions, relational versions) ──────────
create table templates (
  id uuid primary key default gen_random_uuid(),
  church_id uuid references churches on delete cascade, -- null = MissionForm master template
  family text not null,                            -- church_wide, first_impressions, next_gen, production, worship, discipleship, leadership, custom
  source_template_id uuid references templates,    -- copied from a master; drives controlled update adoption
  name text not null,
  archived_at timestamptz
);
create table template_versions (
  id uuid primary key default gen_random_uuid(),
  template_id uuid not null references templates on delete cascade,
  version int not null,
  definition jsonb not null,                       -- stages, lessons, scenarios, experiences, mentor activities, readiness requirements
  content_status text not null default 'starter' check (content_status in ('starter', 'approved')),
  published_at timestamptz,
  unique (template_id, version)
);
create table pathways (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  serving_role_id uuid,                            -- null for a shared foundation
  is_foundation boolean not null default false,
  name text not null,
  archived_at timestamptz,
  unique (church_id, id),
  foreign key (church_id, serving_role_id) references serving_roles (church_id, id)
);
create table pathway_versions (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  pathway_id uuid not null,
  version int not null,
  definition jsonb not null,                       -- stages, activities, prerequisites, conditions, foundation references
  knowledge_refs uuid[] not null default '{}',     -- knowledge records this version teaches (impact analysis)
  status text not null default 'draft' check (status in ('draft', 'published', 'archived')),
  published_at timestamptz,
  unique (pathway_id, version),
  unique (church_id, id),
  foreign key (church_id, pathway_id) references pathways (church_id, id)
);
create table enrollments (                         -- pinned to the version the person started; history survives edits
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  person_id uuid not null,
  pathway_version_id uuid not null,
  mentor_person_id uuid,
  started_at timestamptz not null default now(),
  unique (church_id, id),
  foreign key (church_id, person_id) references people (church_id, id),
  foreign key (church_id, pathway_version_id) references pathway_versions (church_id, id),
  foreign key (church_id, mentor_person_id) references people (church_id, id)
);
create table activity_events (                     -- append-only: completions, acknowledgments, conversations
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  enrollment_id uuid not null,
  activity_key text not null,                      -- key inside the pinned definition
  kind text not null check (kind in ('completed', 'acknowledged', 'demonstrated', 'conversation', 'reopened')),
  recorded_by uuid not null,
  knowledge_revision_id uuid,                      -- exact revision acknowledged, when applicable
  note text,
  at timestamptz not null default now(),
  foreign key (church_id, enrollment_id) references enrollments (church_id, id),
  foreign key (church_id, recorded_by) references people (church_id, id),
  foreign key (church_id, knowledge_revision_id) references knowledge_revisions (church_id, id)
);
create table readiness_confirmations (             -- a person decides; the system never computes readiness
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null,
  enrollment_id uuid not null,
  confirmed_by uuid not null,
  decision text not null check (decision in ('ready', 'not_yet', 'withdrawn')),
  note text,
  at timestamptz not null default now(),
  foreign key (church_id, enrollment_id) references enrollments (church_id, id),
  foreign key (church_id, confirmed_by) references people (church_id, id)
);

-- ── Planning Center (read-only first) ────────────────────────────────────────
create table integration_connections (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  provider text not null check (provider = 'planning_center'),
  external_org_id text not null,                   -- Planning Center organization id; one church, one org
  scopes text[] not null,
  token_ciphertext bytea,                          -- encrypted with a key held outside the database; never logged
  token_expires_at timestamptz,
  refresh_valid_until timestamptz,
  status text not null default 'active' check (status in ('active', 'needs_reauth', 'revoked')),
  connected_by uuid not null,
  revoked_at timestamptz,
  unique (church_id, provider)
);
create table external_ids (                        -- organization-scoped identity map; never email alone
  church_id uuid not null references churches on delete cascade,
  provider text not null,
  external_org_id text not null,
  external_type text not null,                     -- Person, Team, TeamPosition, Campus, Schedule
  external_id text not null,
  local_table text not null,
  local_id uuid not null,
  last_seen_at timestamptz not null default now(),
  primary key (church_id, provider, external_org_id, external_type, external_id)
);
create table sync_runs (
  id uuid primary key default gen_random_uuid(),
  church_id uuid not null references churches on delete cascade,
  direction text not null default 'read' check (direction in ('read', 'write')),
  started_at timestamptz not null default now(),
  finished_at timestamptz,
  outcome text check (outcome in ('ok', 'partial', 'failed')),
  counts jsonb not null default '{}',
  diagnostics jsonb not null default '[]'          -- per-request status, rate-limit headers, error reasons
);

-- ── Audit ────────────────────────────────────────────────────────────────────
create table audit_log (
  id bigserial primary key,
  church_id uuid,
  actor uuid,
  table_name text not null,
  row_id uuid,
  action text not null,
  at timestamptz not null default now()
);

-- ── Row-level security: one rule, every tenant table ─────────────────────────
create or replace function my_church_ids() returns setof uuid language sql stable security definer set search_path = public as $$
  select p.church_id from people p
  join church_memberships m on m.person_id = p.id and m.church_id = p.church_id and m.revoked_at is null
  where p.user_id = auth.uid() and p.archived_at is null
$$;

do $$
declare t text;
begin
  foreach t in array array['campuses','ministries','teams','serving_roles','people','church_memberships',
    'knowledge_records','knowledge_revisions','pathways','pathway_versions','enrollments','activity_events',
    'readiness_confirmations','integration_connections','external_ids','sync_runs','audit_log'] loop
    execute format('alter table %I enable row level security', t);
    execute format('create policy tenant_read on %I for select to authenticated using (church_id in (select my_church_ids()))', t);
    execute format('create policy tenant_write on %I for insert to authenticated with check (church_id in (select my_church_ids()))', t);
    execute format('create policy tenant_update on %I for update to authenticated using (church_id in (select my_church_ids())) with check (church_id in (select my_church_ids()))', t);
    execute format('create policy tenant_delete on %I for delete to authenticated using (church_id in (select my_church_ids()))', t);
    execute format('grant select, insert, update, delete on %I to authenticated', t);
  end loop;
end $$;
-- Role-specific policies (mentor notes, safeguarding, integration tokens readable only by the server) are added per table in MF-003/MF-004.
alter table churches enable row level security;
create policy church_read on churches for select to authenticated using (id in (select my_church_ids()));
grant select on churches to authenticated;
alter table templates enable row level security;
create policy template_read on templates for select to authenticated using (church_id is null or church_id in (select my_church_ids()));
grant select on templates to authenticated;
alter table template_versions enable row level security;
create policy template_version_read on template_versions for select to authenticated
  using (exists (select 1 from templates t where t.id = template_id and (t.church_id is null or t.church_id in (select my_church_ids()))));
grant select on template_versions to authenticated;

-- Approved knowledge and history are immutable.
create or replace function forbid_change() returns trigger language plpgsql as $$
begin raise exception '% rows are immutable', tg_table_name; end $$;
create trigger activity_events_immutable before update or delete on activity_events for each row execute function forbid_change();
create trigger readiness_immutable before update or delete on readiness_confirmations for each row execute function forbid_change();
create or replace function guard_approved_revision() returns trigger language plpgsql as $$
begin
  if old.status = 'approved' and (new.body is distinct from old.body or new.status not in ('approved', 'superseded')) then
    raise exception 'approved knowledge revisions are immutable; create a new revision';
  end if;
  return new;
end $$;
create trigger knowledge_revision_guard before update on knowledge_revisions for each row execute function guard_approved_revision();
