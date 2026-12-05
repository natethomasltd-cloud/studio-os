-- Studio OS 0003 — Knowledge Core, agents, prompt templates, assignments, and the AI record tables (D-33, D-34).
-- Studio OS owns every record here. No AI provider is called by this schema; providers can be swapped
-- without losing company knowledge, conversations or decisions.

create type knowledge_category as enum (
  'founder_directive', 'decision', 'strategy', 'operating_procedure', 'product_spec', 'architecture_standard',
  'security_standard', 'brand', 'commercial_standard', 'agent_instructions', 'development_history',
  'technical_doc', 'conversation_summary', 'imported_document'
);
create type sensitivity as enum ('internal', 'confidential', 'restricted');
create type revision_origin as enum ('founder', 'staff', 'ai_generated', 'imported');
create type revision_status as enum ('draft', 'approved', 'superseded', 'rejected');
create type recipient_kind as enum ('overwatch_chatgpt', 'claude_code', 'codex', 'custom');

-- A knowledge record is a titled thing; its content lives in revisions.
-- workspace_id null = studio-wide knowledge (strategy, standards); otherwise tied to one product or engagement.
create table knowledge_records (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references workspaces (id) on delete cascade,
  category knowledge_category not null,
  title text not null check (length(trim(title)) > 0),
  source text,
  sensitivity sensitivity not null default 'internal',
  created_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  archived_at timestamptz
);

create table knowledge_revisions (
  id uuid primary key default gen_random_uuid(),
  record_id uuid not null references knowledge_records (id) on delete cascade,
  revision int not null,
  body text not null,
  content_hash text not null,
  origin revision_origin not null,
  status revision_status not null default 'draft',
  approved_by uuid references profiles (id),
  approved_at timestamptz,
  created_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  unique (record_id, revision),
  check ((status = 'approved') = (approved_at is not null) or status = 'superseded')
);

-- Revision numbers, hashes and approval rules.
-- Bodies never change after creation. Only founder or admin approve. Approving supersedes the previous approved revision.
create or replace function knowledge_revision_guard() returns trigger
language plpgsql security definer set search_path = public, extensions as $$
begin
  if tg_op = 'INSERT' then
    select coalesce(max(revision), 0) + 1 into new.revision from knowledge_revisions where record_id = new.record_id;
    new.content_hash := encode(digest(new.body, 'sha256'), 'hex');
    new.created_by := coalesce(auth.uid(), new.created_by);
    if new.status = 'superseded' then raise exception 'A new revision cannot start superseded'; end if;
  else
    if new.body is distinct from old.body or new.content_hash is distinct from old.content_hash or new.origin is distinct from old.origin then
      raise exception 'Knowledge revisions are immutable; create a new revision' using errcode = 'check_violation';
    end if;
    if old.status in ('superseded', 'rejected') and new.status is distinct from old.status then
      raise exception 'A % revision cannot change status', old.status using errcode = 'check_violation';
    end if;
  end if;
  if new.status = 'approved' and (tg_op = 'INSERT' or old.status <> 'approved') then
    if auth.uid() is not null and not is_founder_or_admin() then
      raise exception 'Only founder or admin can approve knowledge' using errcode = 'insufficient_privilege';
    end if;
    new.approved_by := coalesce(auth.uid(), new.approved_by);
    new.approved_at := now();
  end if;
  return new;
end $$;
create trigger knowledge_revision_guard before insert or update on knowledge_revisions
  for each row execute function knowledge_revision_guard();

create or replace function knowledge_supersede() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.status = 'approved' then
    update knowledge_revisions set status = 'superseded'
    where record_id = new.record_id and id <> new.id and status = 'approved';
  end if;
  return new;
end $$;
create trigger knowledge_supersede after insert or update of status on knowledge_revisions
  for each row execute function knowledge_supersede();

create trigger knowledge_revisions_no_delete before delete on knowledge_revisions
  for each row execute function forbid_change();

-- The current authoritative text of each record, if one is approved.
create or replace view knowledge_current with (security_invoker = true) as
select r.*, v.id as revision_id, v.revision, v.body, v.content_hash, v.origin, v.approved_at,
  exists (select 1 from knowledge_revisions d where d.record_id = r.id and d.status = 'draft') as has_draft
from knowledge_records r
left join knowledge_revisions v on v.record_id = r.id and v.status = 'approved';

-- Who may read knowledge: restricted = founder or admin; confidential = staff; internal = staff,
-- plus contractors for records tied to a workspace they're assigned to. Customers never.
create or replace function can_read_knowledge(rec knowledge_records) returns boolean
language sql stable security definer set search_path = public as $$
  select case rec.sensitivity
    when 'restricted' then is_founder_or_admin()
    when 'confidential' then is_staff()
    else is_staff() or (rec.workspace_id is not null and can_work_in(rec.workspace_id))
  end
$$;

-- ---------- Agents, templates, assignments ----------

-- An agent definition. provider and model stay null until a paid API is approved (D-13).
create table ai_agents (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  recipient_kind recipient_kind not null,
  description text,
  instructions_record_id uuid references knowledge_records (id),
  provider text,
  model text,
  permissions jsonb not null default '{}',
  active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table tasks add constraint tasks_agent_fk foreign key (assignee_agent_id) references ai_agents (id);

create table prompt_templates (
  id uuid primary key default gen_random_uuid(),
  recipient_kind recipient_kind not null,
  name text not null,
  purpose text not null,
  body text not null,
  version int not null default 1,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  unique (recipient_kind, name, version)
);

-- A generated assignment is frozen: its text and the exact context revisions it used.
create table assignments (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null,
  task_id uuid not null,
  agent_id uuid not null references ai_agents (id),
  template_id uuid references prompt_templates (id),
  version int not null,
  body text not null,
  context_manifest jsonb not null,
  content_hash text not null,
  status text not null default 'generated' check (status in ('generated', 'exported', 'result_submitted', 'closed')),
  created_by uuid references profiles (id),
  created_at timestamptz not null default now(),
  exported_at timestamptz,
  unique (task_id, version),
  foreign key (workspace_id, task_id) references tasks (workspace_id, id) on delete cascade
);

create or replace function assignment_guard() returns trigger
language plpgsql security definer set search_path = public, extensions as $$
begin
  if tg_op = 'INSERT' then
    select coalesce(max(version), 0) + 1 into new.version from assignments where task_id = new.task_id;
    new.content_hash := encode(digest(new.body, 'sha256'), 'hex');
    new.created_by := coalesce(auth.uid(), new.created_by);
  elsif new.body is distinct from old.body or new.context_manifest is distinct from old.context_manifest then
    raise exception 'Assignments are immutable; generate a new version' using errcode = 'check_violation';
  end if;
  return new;
end $$;
create trigger assignment_guard before insert or update on assignments for each row execute function assignment_guard();

alter table evidence add constraint evidence_assignment_fk foreign key (assignment_id) references assignments (id);

-- What an agent sent back, pasted in by a person. It becomes unverified evidence on the task; it never completes the task.
create table assignment_results (
  id uuid primary key default gen_random_uuid(),
  assignment_id uuid not null references assignments (id) on delete cascade,
  body text not null,
  submitted_by uuid references profiles (id),
  created_at timestamptz not null default now()
);

create or replace function assignment_result_to_evidence() returns trigger
language plpgsql security definer set search_path = public as $$
declare a assignments;
begin
  select * into a from assignments where id = new.assignment_id;
  insert into evidence (workspace_id, task_id, kind, summary, assignment_id, submitted_by, submitted_via)
  values (a.workspace_id, a.task_id, 'agent_result', left(new.body, 500), a.id, auth.uid(), 'agent_manual');
  update assignments set status = 'result_submitted' where id = a.id and status in ('generated', 'exported');
  return new;
end $$;
create trigger assignment_result_evidence after insert on assignment_results
  for each row execute function assignment_result_to_evidence();

-- ---------- AI Intelligence workspace records (AMD-FA-003). Tables exist now; no provider writes to them yet. ----------

create table ai_conversations (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references workspaces (id) on delete cascade,
  title text not null,
  created_by uuid references profiles (id),
  created_at timestamptz not null default now()
);

create table ai_conversation_agents (
  conversation_id uuid not null references ai_conversations (id) on delete cascade,
  agent_id uuid not null references ai_agents (id),
  primary key (conversation_id, agent_id)
);

create table ai_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references ai_conversations (id) on delete cascade,
  author_kind text not null check (author_kind in ('person', 'agent', 'system')),
  author_user_id uuid references profiles (id),
  author_agent_id uuid references ai_agents (id),
  body text not null,
  provider text,
  model text,
  input_tokens int,
  output_tokens int,
  created_at timestamptz not null default now(),
  check ((author_kind = 'person') = (author_user_id is not null)),
  check ((author_kind = 'agent') = (author_agent_id is not null))
);

-- Anything an agent wants done is a proposal. Consequential kinds can't execute without a recorded approval.
create table ai_action_proposals (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references workspaces (id) on delete cascade,
  proposed_by_agent_id uuid not null references ai_agents (id),
  conversation_id uuid references ai_conversations (id),
  action_type text not null check (action_type in (
    'create_requirement', 'create_task', 'update_task', 'submit_evidence', 'record_decision',
    'financial_commitment', 'production_release', 'other')),
  payload jsonb not null,
  status text not null default 'proposed' check (status in ('proposed', 'approved', 'rejected', 'executed')),
  approval_id uuid references approvals (id),
  created_at timestamptz not null default now(),
  check (status not in ('approved', 'executed') or approval_id is not null)
);

create table ai_usage_events (
  id bigint generated always as identity primary key,
  agent_id uuid references ai_agents (id),
  conversation_id uuid references ai_conversations (id),
  provider text not null,
  model text not null,
  input_tokens int not null default 0,
  output_tokens int not null default 0,
  cost_micros bigint not null default 0,
  created_at timestamptz not null default now()
);

create table ai_budgets (
  id uuid primary key default gen_random_uuid(),
  scope text not null default 'studio' check (scope in ('studio', 'agent', 'workspace')),
  scope_id uuid,
  monthly_limit_micros bigint not null check (monthly_limit_micros >= 0),
  created_at timestamptz not null default now()
);

-- ---------- Row-level security ----------

alter table knowledge_records enable row level security;
alter table knowledge_revisions enable row level security;
alter table ai_agents enable row level security;
alter table prompt_templates enable row level security;
alter table assignments enable row level security;
alter table assignment_results enable row level security;
alter table ai_conversations enable row level security;
alter table ai_conversation_agents enable row level security;
alter table ai_messages enable row level security;
alter table ai_action_proposals enable row level security;
alter table ai_usage_events enable row level security;
alter table ai_budgets enable row level security;

create policy kr_read on knowledge_records for select to authenticated using (can_read_knowledge(knowledge_records));
create policy kr_insert on knowledge_records for insert to authenticated with check (is_staff());
create policy kr_update on knowledge_records for update to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

create policy kv_read on knowledge_revisions for select to authenticated
  using (exists (select 1 from knowledge_records r where r.id = record_id and can_read_knowledge(r)));
create policy kv_insert on knowledge_revisions for insert to authenticated
  with check (is_staff() and exists (select 1 from knowledge_records r where r.id = record_id and can_read_knowledge(r)));
create policy kv_update on knowledge_revisions for update to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

create policy agents_read on ai_agents for select to authenticated using (is_staff());
create policy agents_write on ai_agents for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());
create policy templates_read on prompt_templates for select to authenticated using (is_staff());
create policy templates_write on prompt_templates for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

create policy asg_all on assignments for all to authenticated using (can_work_in(workspace_id)) with check (can_work_in(workspace_id));
create policy asg_res_all on assignment_results for all to authenticated
  using (exists (select 1 from assignments a where a.id = assignment_id and can_work_in(a.workspace_id)))
  with check (exists (select 1 from assignments a where a.id = assignment_id and can_work_in(a.workspace_id)));

-- The Intelligence workspace is founder and admin only until it is designed in detail.
create policy conv_all on ai_conversations for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());
create policy conv_agents_all on ai_conversation_agents for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());
create policy msg_all on ai_messages for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());
create policy prop_all on ai_action_proposals for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());
create policy usage_read on ai_usage_events for select to authenticated using (is_founder_or_admin());
create policy budgets_all on ai_budgets for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

select attach_audit(t) from unnest(array[
  'knowledge_records', 'knowledge_revisions', 'ai_agents', 'prompt_templates', 'assignments', 'assignment_results',
  'ai_conversations', 'ai_action_proposals', 'ai_budgets'
]::regclass[]) t;

grant select, insert, update, delete on all tables in schema public to authenticated;
revoke all on all tables in schema public from anon;
revoke update, delete on approvals from authenticated;
revoke insert, update, delete on audit_log, outbox_events, ai_usage_events from authenticated;
revoke delete on knowledge_revisions, assignments from authenticated;
