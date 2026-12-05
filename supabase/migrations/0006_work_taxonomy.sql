-- Studio OS 0006 — distinguish standards, requirements, epics, executable tasks, acceptance criteria and defects.
--
--   standard            governing rule (architecture, security, design, definition of done). Applies to work; is never "done".
--   requirement         a capability the product must have. Must trace to at least one task.
--   context             background (business model, planning notes). Kept for reference; not work.
--   epic                a body of work grouping tasks, usually one spec section in one release.
--   task                an executable assignment. needs_refinement = drafted from the spec, not yet assignable.
--   acceptance criterion  one checkable statement on a task, met only with verified evidence.
--   defect              something built that doesn't work as accepted. Tracked separately from features.

create type requirement_type as enum ('standard', 'requirement', 'context');
alter table requirements add column requirement_type requirement_type not null default 'requirement';

create table epics (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  ref text not null,
  title text not null,
  description text,
  module text,
  source_section text,
  target_release_id uuid,
  created_at timestamptz not null default now(),
  unique (workspace_id, ref),
  unique (workspace_id, id),
  foreign key (workspace_id, target_release_id) references releases (workspace_id, id)
);

alter table tasks add column epic_id uuid;
alter table tasks add constraint tasks_epic_same_workspace foreign key (workspace_id, epic_id) references epics (workspace_id, id);
alter table tasks add column needs_refinement boolean not null default false;

-- A draft task can't be handed to an engineer or agent until someone refines it into an executable assignment.
create or replace function task_refinement_guard() returns trigger language plpgsql as $$
begin
  if new.needs_refinement and new.status in ('in_development', 'review', 'testing', 'accepted', 'released') then
    raise exception 'Task % is a draft from the spec. Refine it (scope, acceptance criteria, estimate) before work starts', new.ref
      using errcode = 'check_violation';
  end if;
  return new;
end $$;
create trigger tasks_refinement_guard before insert or update on tasks for each row execute function task_refinement_guard();

-- Standards that govern a task's work: included as context in its assignments, never completed by it.
create table task_standards (
  workspace_id uuid not null,
  task_id uuid not null,
  requirement_id uuid not null,
  primary key (task_id, requirement_id),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade,
  foreign key (workspace_id, requirement_id) references requirements (workspace_id, id) on delete cascade
);

-- Only real requirements count as delivered by a task; standards and context link through task_standards or not at all.
create or replace function task_requirement_type_guard() returns trigger language plpgsql as $$
declare t requirement_type;
begin
  select requirement_type into t from requirements where id = new.requirement_id;
  if tg_table_name = 'task_requirements' and t <> 'requirement' then
    raise exception 'Only requirements are delivered by tasks; % items are linked as standards or kept as context', t using errcode = 'check_violation';
  end if;
  if tg_table_name = 'task_standards' and t <> 'standard' then
    raise exception 'Only standards can govern a task' using errcode = 'check_violation';
  end if;
  return new;
end $$;
create trigger task_requirements_type before insert or update on task_requirements for each row execute function task_requirement_type_guard();
create trigger task_standards_type before insert or update on task_standards for each row execute function task_requirement_type_guard();

create type criterion_status as enum ('open', 'met', 'not_met');

create table acceptance_criteria (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null,
  task_id uuid not null,
  position int not null,
  statement text not null check (length(trim(statement)) > 0),
  status criterion_status not null default 'open',
  evidence_id uuid references evidence (id),
  decided_by uuid references profiles (id),
  decided_at timestamptz,
  created_at timestamptz not null default now(),
  unique (task_id, position),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade
);

-- A criterion is met only against verified evidence on the same task, and only staff who can verify may mark it.
create or replace function criterion_guard() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.status = 'met' and (tg_op = 'INSERT' or old.status is distinct from 'met') then
    if new.evidence_id is null or not exists (
      select 1 from evidence e where e.id = new.evidence_id and e.task_id = new.task_id and e.verified_at is not null
    ) then
      raise exception 'A criterion is met only against verified evidence on this task' using errcode = 'check_violation';
    end if;
    if auth.uid() is not null and not has_studio_role(array['founder', 'studio_admin', 'engineer', 'qa', 'project_manager']::studio_role[]) then
      raise exception 'Only founder, admin, engineering, QA or project management can mark criteria' using errcode = 'insufficient_privilege';
    end if;
  end if;
  if new.status <> 'open' and (tg_op = 'INSERT' or old.status is distinct from new.status) then
    new.decided_by := coalesce(auth.uid(), new.decided_by);
    new.decided_at := now();
  end if;
  return new;
end $$;
create trigger acceptance_criteria_guard before insert or update on acceptance_criteria for each row execute function criterion_guard();

-- Acceptance now also requires every criterion met (when a task has criteria).
create or replace function task_criteria_guard() returns trigger
language plpgsql security definer set search_path = public as $$
declare open_n int;
begin
  if new.status in ('accepted', 'released') and old.status not in ('accepted', 'released') then
    select count(*) into open_n from acceptance_criteria where task_id = new.id and status <> 'met';
    if open_n > 0 then
      raise exception 'Task % has % acceptance criteria not yet met', new.ref, open_n using errcode = 'check_violation';
    end if;
  end if;
  return new;
end $$;
create trigger tasks_criteria_guard before update on tasks for each row execute function task_criteria_guard();

create type defect_severity as enum ('critical', 'high', 'medium', 'low');
create type defect_status as enum ('open', 'fixing', 'resolved', 'wont_fix');

create table defects (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references workspaces (id) on delete cascade,
  ref text not null,
  title text not null check (length(trim(title)) > 0),
  severity defect_severity not null default 'medium',
  status defect_status not null default 'open',
  steps text,
  expected text,
  actual text,
  found_in_task_id uuid,
  fix_task_id uuid,
  found_in_release_id uuid,
  resolution text,
  reported_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  resolved_at timestamptz,
  unique (workspace_id, ref),
  foreign key (workspace_id, found_in_task_id) references tasks (workspace_id, id),
  foreign key (workspace_id, fix_task_id) references tasks (workspace_id, id),
  foreign key (workspace_id, found_in_release_id) references releases (workspace_id, id),
  check (status not in ('resolved', 'wont_fix') or resolution is not null)
);

create or replace function defect_stamp() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if tg_op = 'INSERT' then
    new.reported_by := coalesce(auth.uid(), new.reported_by);
    if new.ref is null or new.ref = '' then
      select 'DEF-' || lpad((coalesce(max(substring(ref from '\d+$')::int), 0) + 1)::text, 3, '0') into new.ref from defects where workspace_id = new.workspace_id;
    end if;
  end if;
  if new.status in ('resolved', 'wont_fix') and (tg_op = 'INSERT' or old.status not in ('resolved', 'wont_fix')) then new.resolved_at := now(); end if;
  return new;
end $$;
create trigger defects_stamp before insert or update on defects for each row execute function defect_stamp();

-- A release can't be marked released while a critical defect found in it is still open (spec section 20).
create or replace function release_defect_guard() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.status = 'released' and old.status <> 'released' and exists (
    select 1 from defects d where d.found_in_release_id = new.id and d.severity = 'critical' and d.status in ('open', 'fixing')
  ) then
    raise exception 'Release % has an open critical defect', new.version using errcode = 'check_violation';
  end if;
  return new;
end $$;
create trigger releases_defect_guard before update on releases for each row execute function release_defect_guard();

-- Requirements traceability: each requirement with how it is covered.
create or replace view requirement_trace with (security_invoker = true) as
select r.id, r.workspace_id, r.ref, r.title, r.requirement_type, r.section, r.security_critical,
  (select count(*) from task_requirements tr where tr.requirement_id = r.id)::int as tasks,
  (select count(*) from task_requirements tr join tasks t on t.id = tr.task_id where tr.requirement_id = r.id and t.status in ('accepted', 'released'))::int as delivered,
  (select count(*) from task_standards ts where ts.requirement_id = r.id)::int as governs
from requirements r
where can_work_in(r.workspace_id);  -- studio-side view only; customers see published requirements, never their internal trace

-- Recommendations never offer draft tasks: they can't be handed to anyone yet (rebuilt below with the view).

-- The readiness view captures columns at creation; rebuild it so it includes the new task columns.
drop function recommend_tasks(uuid, int, int);
drop view task_readiness;
create view task_readiness with (security_invoker = true) as
select t.*,
  (select count(*) from task_dependencies d join tasks p on p.id = d.depends_on_id
    where d.task_id = t.id and p.status not in ('accepted', 'released')) as open_dependencies,
  (select count(*) from task_dependencies d where d.depends_on_id = t.id) as unblocks
from tasks t;
grant select on task_readiness to authenticated;

create function recommend_tasks(p_workspace uuid, p_minutes int, p_limit int default 8)
returns table (task_id uuid, ref text, title text, module text, priority smallint, status task_status,
  est_founder_minutes int, est_engineering_minutes int, estimate_provisional boolean, business_impact smallint,
  unblocks bigint, security_critical boolean, score numeric, reason text)
language sql stable security invoker as $$
  select r.id, r.ref, r.title, r.module, r.priority, r.status, r.est_founder_minutes, r.est_engineering_minutes,
    r.estimate_provisional, r.business_impact, r.unblocks, r.security_critical,
    round((4 - r.priority) * 10 + r.business_impact * 4 + case when r.security_critical then 8 else 0 end
      + least(r.unblocks, 5) * 3 + case when r.status = 'ready' then 5 else 0 end
      + case when r.status in ('review', 'testing') then 12 else 0 end
      - case when r.estimate_provisional then 2 else 0 end
      + case when rel.version = cur.version then 20 when rel.version = 'later' then -15 else 0 end, 1) as score,
    concat_ws(' · ',
      case when r.status in ('review', 'testing') then 'Waiting on your review' end,
      case when r.unblocks > 0 then 'Unblocks ' || r.unblocks || ' task' || case when r.unblocks > 1 then 's' end end,
      case when r.priority = 1 then 'Top priority' end,
      case when r.security_critical then 'Security-critical' end,
      case when rel.version = cur.version then 'In the current release' end,
      case when r.est_founder_minutes = 0 then 'Agent work: just send the assignment' end) as reason
  from task_readiness r
  left join releases rel on rel.id = r.target_release_id
  left join lateral (select min(version) version from releases where workspace_id = p_workspace and status <> 'released' and version <> 'later') cur on true
  where r.workspace_id = p_workspace
    and not r.needs_refinement
    and r.status in ('backlog', 'ready', 'review', 'testing')
    and r.open_dependencies = 0
    and r.est_founder_minutes is not null
    and r.est_founder_minutes <= p_minutes
  order by score desc, r.est_founder_minutes desc
  limit p_limit
$$;
grant execute on function recommend_tasks(uuid, int, int) to authenticated;

-- Provisional estimates skip drafts too.
create or replace function propose_estimates(p_workspace uuid) returns int
language plpgsql security invoker as $$
declare n int;
begin
  if not is_founder_or_admin() then
    raise exception 'Only the founder or an admin can propose estimates' using errcode = 'insufficient_privilege';
  end if;
  with sized as (
    select t.id, (select count(*) from task_requirements tr where tr.task_id = t.id) as reqs, t.security_critical as sec
    from tasks t join releases r on r.id = t.target_release_id
    where t.workspace_id = p_workspace and r.version <> 'later' and not t.needs_refinement
      and t.est_founder_minutes is null and t.est_engineering_minutes is null and t.status in ('backlog', 'ready')
  )
  update tasks t set
    est_engineering_minutes = least(600, 30 + s.reqs * 20 + case when s.sec then 60 else 0 end),
    est_founder_minutes = least(60, (10 + s.reqs * 2 + case when s.sec then 10 else 0 end) / 5 * 5),
    estimate_provisional = true
  from sized s where t.id = s.id;
  get diagnostics n = row_count;
  return n;
end $$;

alter table epics enable row level security;
alter table task_standards enable row level security;
alter table acceptance_criteria enable row level security;
alter table defects enable row level security;

create policy epics_read on epics for select to authenticated using (can_work_in(workspace_id));
create policy epics_write on epics for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy tstd_all on task_standards for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy ac_all on acceptance_criteria for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy defects_all on defects for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));

select attach_audit(t) from unnest(array['epics', 'task_standards', 'acceptance_criteria', 'defects']::regclass[]) t;

grant select, insert, update, delete on epics, task_standards, acceptance_criteria, defects to authenticated;
grant select on requirement_trace to authenticated;
