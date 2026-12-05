-- Studio OS 0002 — development engines shared by internal products and customer engagements (D-30):
-- requirements, tasks, dependencies, code references, attachments, evidence, approvals, releases.
-- Internal products need no customer, proposal, invoice or agreement to move.

create type task_status as enum (
  'backlog', 'ready', 'in_development', 'blocked', 'review', 'testing', 'accepted', 'released', 'deferred'
);
create type release_status as enum ('planned', 'in_progress', 'released');

-- Every requirement keeps a stable reference to the line it came from.
create table requirements (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  ref text not null,
  title text not null,
  body text,
  source_doc text,
  source_line int,
  section text,
  grp text,
  kind text not null default 'item',
  security_critical boolean not null default false,
  visibility visibility not null default 'internal',
  created_at timestamptz not null default now(),
  unique (workspace_id, ref),
  unique (workspace_id, id)
);

create table releases (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  version text not null,
  name text not null,
  status release_status not null default 'planned',
  target_date date,
  released_at timestamptz,
  changelog text,
  known_limitations text,
  deployment_url text,
  deployment_verified_by uuid references profiles (id),
  deployment_verified_at timestamptz,
  created_at timestamptz not null default now(),
  unique (workspace_id, version),
  unique (workspace_id, id),
  -- A release is released only once its deployment has been verified by a person.
  check (status <> 'released' or (released_at is not null and deployment_verified_at is not null and deployment_verified_by is not null))
);

create table tasks (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  ref text not null,
  module text,
  title text not null check (length(trim(title)) > 0),
  description text,
  business_justification text,
  source_section text,
  priority smallint not null default 2 check (priority between 1 and 3),
  business_impact smallint not null default 3 check (business_impact between 1 and 5),
  status task_status not null default 'backlog',
  blocked_reason text,
  est_engineering_minutes int check (est_engineering_minutes >= 0),
  est_founder_minutes int check (est_founder_minutes >= 0),
  actual_engineering_minutes int check (actual_engineering_minutes >= 0),
  actual_founder_minutes int check (actual_founder_minutes >= 0),
  implementation_notes text,
  acceptance_criteria text,
  security_notes text,
  security_critical boolean not null default false,
  assignee_user_id uuid references profiles (id),
  assignee_agent_id uuid,
  target_release_id uuid,
  actual_release_id uuid,
  visibility visibility not null default 'internal',
  source_key text,
  created_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (workspace_id, ref),
  unique (workspace_id, id),
  -- Releases must belong to the same workspace (composite foreign keys make cross-workspace links impossible).
  foreign key (workspace_id, target_release_id) references releases (workspace_id, id),
  foreign key (workspace_id, actual_release_id) references releases (workspace_id, id),
  check (status <> 'blocked' or blocked_reason is not null)
);
create index tasks_ws_status on tasks (workspace_id, status);

create table task_requirements (
  workspace_id uuid not null,
  task_id uuid not null,
  requirement_id uuid not null,
  primary key (task_id, requirement_id),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade,
  foreign key (workspace_id, requirement_id) references requirements (workspace_id, id) on delete cascade
);

create table task_dependencies (
  workspace_id uuid not null,
  task_id uuid not null,
  depends_on_id uuid not null,
  primary key (task_id, depends_on_id),
  check (task_id <> depends_on_id),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade,
  foreign key (workspace_id, depends_on_id) references tasks (workspace_id, id) on delete cascade
);

-- Reject a dependency that would create a cycle.
create or replace function prevent_dependency_cycle() returns trigger language plpgsql as $$
begin
  if exists (
    with recursive chain(id) as (
      select new.depends_on_id
      union
      select d.depends_on_id from task_dependencies d join chain c on d.task_id = c.id
    ) select 1 from chain where id = new.task_id
  ) then
    raise exception 'Dependency would create a cycle' using errcode = 'check_violation';
  end if;
  return new;
end $$;
create trigger task_dependency_cycle before insert or update on task_dependencies
  for each row execute function prevent_dependency_cycle();

create table task_code_refs (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null,
  task_id uuid not null,
  kind text not null check (kind in ('repository', 'branch', 'commit', 'pull_request')),
  value text not null,
  url text check (url is null or url ~ '^https://'),
  created_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade
);

-- Files live in private storage; this row is the record. Type and size are checked here and again on upload.
create table attachments (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  storage_path text not null unique,
  file_name text not null,
  mime_type text not null check (mime_type in (
    'image/png', 'image/jpeg', 'image/webp', 'image/gif', 'application/pdf', 'text/plain', 'text/markdown', 'text/csv',
    'application/json', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', 'video/mp4')),
  size_bytes bigint not null check (size_bytes > 0 and size_bytes <= 26214400),
  sha256 text check (sha256 ~ '^[0-9a-f]{64}$'),
  uploaded_by uuid references profiles (id),
  visibility visibility not null default 'internal',
  created_at timestamptz not null default now(),
  unique (workspace_id, id)
);

-- Implementation evidence. Anything an agent submits starts unverified; only a person verifies.
create table evidence (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null,
  task_id uuid not null,
  kind text not null check (kind in ('test_run', 'screenshot', 'preview_link', 'pull_request', 'commit', 'deployment', 'agent_result', 'note')),
  summary text not null,
  url text check (url is null or url ~ '^https://'),
  attachment_id uuid,
  assignment_id uuid,
  submitted_by uuid references profiles (id),
  submitted_via text not null default 'person' check (submitted_via in ('person', 'agent_manual')),
  verified_by uuid references profiles (id),
  verified_at timestamptz,
  created_at timestamptz not null default now(),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade,
  foreign key (workspace_id, attachment_id) references attachments (workspace_id, id),
  check ((verified_by is null) = (verified_at is null))
);

-- One approval table for everything (designs, quotes, acceptance, gate exceptions, knowledge, tasks).
-- Append-only: a decision is never edited; a new decision is a new row.
create table approvals (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references workspaces (id),
  kind text not null,
  subject_type text not null,
  subject_id uuid not null,
  subject_revision text,
  subject_hash text,
  decision text not null check (decision in ('approved', 'rejected')),
  approver_id uuid not null references profiles (id),
  authority text not null,
  step_up_method text check (step_up_method in ('mfa', 'email_code')),
  note text,
  created_at timestamptz not null default now()
);
create index approvals_subject on approvals (subject_type, subject_id);

create or replace function forbid_change() returns trigger language plpgsql as $$
begin
  raise exception '% rows are append-only', tg_table_name using errcode = 'insufficient_privilege';
end $$;
create trigger approvals_append_only before update or delete on approvals for each row execute function forbid_change();

-- Approvals always record the real approver and the authority their role carries at that moment.
create or replace function approvals_stamp() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.approver_id := auth.uid();
  if new.kind = 'founder_acceptance' and not has_studio_role(array['founder']::studio_role[]) then
    raise exception 'Only the founder can give founder acceptance' using errcode = 'insufficient_privilege';
  end if;
  if new.kind = 'founder_acceptance' and not session_mfa_verified() then
    raise exception 'Founder acceptance requires an MFA-verified session' using errcode = 'insufficient_privilege';
  end if;
  new.authority := coalesce(current_studio_role()::text, new.authority);
  return new;
end $$;
create trigger approvals_stamp before insert on approvals for each row execute function approvals_stamp();

-- ---------- Status rules: completion takes evidence, not claims ----------

create or replace function task_status_guard() returns trigger
language plpgsql security definer set search_path = public as $$
declare verified int; accepted boolean; rel release_status;
begin
  new.updated_at := now();
  if new.status = old.status then return new; end if;

  if new.status = 'deferred' and new.security_critical then
    raise exception 'Security-critical tasks cannot be deferred' using errcode = 'check_violation';
  end if;

  if new.status in ('accepted', 'released') then
    select count(*) into verified from evidence where task_id = new.id and verified_at is not null;
    if verified = 0 then
      raise exception 'Task % needs verified evidence before it can be %', new.ref, new.status using errcode = 'check_violation';
    end if;
    select exists (
      select 1 from approvals a
      where a.subject_type = 'task' and a.subject_id = new.id and a.kind = 'founder_acceptance' and a.decision = 'approved'
        and a.created_at = (select max(created_at) from approvals b where b.subject_type = 'task' and b.subject_id = new.id and b.kind = 'founder_acceptance')
    ) into accepted;
    if not accepted then
      raise exception 'Task % needs founder acceptance before it can be %', new.ref, new.status using errcode = 'check_violation';
    end if;
  end if;

  if new.status = 'released' then
    select status into rel from releases where id = new.actual_release_id;
    if rel is distinct from 'released' then
      raise exception 'Task % can only be released inside a verified, released release', new.ref using errcode = 'check_violation';
    end if;
  end if;
  return new;
end $$;
create trigger tasks_status_guard before update on tasks for each row execute function task_status_guard();

-- Agents cannot verify; people verify. Contractors cannot verify their own submissions.
create or replace function evidence_verify_guard() returns trigger
language plpgsql security definer set search_path = public as $$
declare newly_verified boolean;
begin
  if tg_op = 'INSERT' then
    newly_verified := new.verified_at is not null;
    new.submitted_by := coalesce(auth.uid(), new.submitted_by);
  else
    newly_verified := new.verified_at is not null and old.verified_at is null;
    if old.verified_at is not null and (new.summary is distinct from old.summary or new.url is distinct from old.url
        or new.verified_at is distinct from old.verified_at) then
      raise exception 'Verified evidence cannot be edited' using errcode = 'check_violation';
    end if;
  end if;
  if newly_verified then
    if not has_studio_role(array['founder', 'studio_admin', 'engineer', 'qa', 'project_manager']::studio_role[]) then
      raise exception 'Only founder, admin, engineering, QA or project management can verify evidence' using errcode = 'insufficient_privilege';
    end if;
    new.verified_by := auth.uid();
  end if;
  return new;
end $$;
create trigger evidence_verify before insert or update on evidence for each row execute function evidence_verify_guard();

-- ---------- Readiness and the Available Time recommender ----------

-- A task is ready to start now when nothing it depends on is still unfinished.
create or replace view task_readiness with (security_invoker = true) as
select t.*,
  (select count(*) from task_dependencies d join tasks p on p.id = d.depends_on_id
    where d.task_id = t.id and p.status not in ('accepted', 'released')) as open_dependencies,
  (select count(*) from task_dependencies d where d.depends_on_id = t.id) as unblocks
from tasks t;

-- Recommend work that fits the founder's available minutes. Founder minutes and engineering minutes stay separate.
-- Blocked work and work with unfinished dependencies is never offered as actionable.
create or replace function recommend_tasks(p_workspace uuid, p_minutes int, p_limit int default 8)
returns table (task_id uuid, ref text, title text, module text, priority smallint, status task_status,
  est_founder_minutes int, est_engineering_minutes int, score numeric, reason text)
language sql stable security invoker as $$
  select r.id, r.ref, r.title, r.module, r.priority, r.status, r.est_founder_minutes, r.est_engineering_minutes,
    round((4 - r.priority) * 10 + r.business_impact * 4 + case when r.security_critical then 8 else 0 end
      + least(r.unblocks, 5) * 3 + case when r.status = 'ready' then 5 else 0 end
      + case when r.status in ('review', 'testing') then 12 else 0 end, 1) as score,
    concat_ws('; ',
      'P' || r.priority,
      case when r.status in ('review', 'testing') then 'waiting on your review' end,
      case when r.unblocks > 0 then 'unblocks ' || r.unblocks || ' task' || case when r.unblocks > 1 then 's' end end,
      case when r.security_critical then 'security-critical' end,
      'about ' || r.est_founder_minutes || ' min of your time') as reason
  from task_readiness r
  where r.workspace_id = p_workspace
    and r.status in ('backlog', 'ready', 'review', 'testing')
    and r.open_dependencies = 0
    and r.est_founder_minutes is not null
    and r.est_founder_minutes <= p_minutes
  order by score desc, r.est_founder_minutes desc
  limit p_limit
$$;

-- ---------- Row-level security ----------

alter table requirements enable row level security;
alter table releases enable row level security;
alter table tasks enable row level security;
alter table task_requirements enable row level security;
alter table task_dependencies enable row level security;
alter table task_code_refs enable row level security;
alter table attachments enable row level security;
alter table evidence enable row level security;
alter table approvals enable row level security;

-- Studio side: anyone who can work in the workspace. Customer side: published rows of their own engagement only.
create policy req_read on requirements for select to authenticated
  using (can_work_in(workspace_id) or (visibility = 'published' and is_customer_of(workspace_id)));
create policy req_write on requirements for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

create policy rel_read on releases for select to authenticated using (can_work_in(workspace_id));
create policy rel_write on releases for all to authenticated
  using (has_studio_role(array['founder', 'studio_admin', 'project_manager', 'engineer']::studio_role[]) and can_work_in(workspace_id))
  with check (has_studio_role(array['founder', 'studio_admin', 'project_manager', 'engineer']::studio_role[]) and can_work_in(workspace_id));

create policy tasks_read on tasks for select to authenticated
  using (can_work_in(workspace_id) or (visibility = 'published' and is_customer_of(workspace_id)));
create policy tasks_write on tasks for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

create policy treq_all on task_requirements for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy tdep_all on task_dependencies for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy tref_all on task_code_refs for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

create policy att_read on attachments for select to authenticated
  using (can_work_in(workspace_id) or (visibility = 'published' and is_customer_of(workspace_id)));
create policy att_write on attachments for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

create policy ev_all on evidence for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

create policy appr_read on approvals for select to authenticated
  using ((workspace_id is null and is_staff()) or can_work_in(workspace_id) or is_customer_of(workspace_id));
create policy appr_insert on approvals for insert to authenticated
  with check ((workspace_id is null and is_staff()) or can_work_in(workspace_id));

select attach_audit(t) from unnest(array[
  'requirements', 'releases', 'tasks', 'task_requirements', 'task_dependencies', 'task_code_refs', 'attachments', 'evidence', 'approvals'
]::regclass[]) t;

grant select, insert, update, delete on all tables in schema public to authenticated;
revoke all on all tables in schema public from anon;
revoke update, delete on approvals from authenticated;
revoke insert, update, delete on audit_log, outbox_events from authenticated;
grant execute on function recommend_tasks(uuid, int, int) to authenticated;
