-- Studio OS 0001 — platform: people, organizations, workspaces, branding, audit log, outbox.
-- Access rule: the database decides who sees what. The interface never is the protection.

create extension if not exists pgcrypto;

create type studio_role as enum (
  'founder', 'studio_admin', 'sales', 'project_manager', 'designer', 'engineer', 'qa', 'finance', 'support', 'contractor'
);
create type customer_role as enum ('customer_owner', 'customer_approver', 'customer_contributor', 'customer_viewer');
create type workspace_kind as enum ('engagement', 'product');
create type visibility as enum ('internal', 'published');

-- Studio branding is configuration, never code (D-28). Exactly one row.
create table studio_settings (
  id boolean primary key default true check (id),
  studio_name text not null default 'Studio OS',
  logo_url text,
  portal_name text not null default 'Client Portal',
  email_from_name text,
  email_from_address text,
  email_domain text,
  updated_at timestamptz not null default now()
);
insert into studio_settings default values;

create table profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null,
  display_name text,
  created_at timestamptz not null default now()
);

create table studio_members (
  user_id uuid primary key references profiles (id) on delete cascade,
  role studio_role not null,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) > 0),
  industry text,
  is_demo boolean not null default false,
  created_at timestamptz not null default now()
);

create table organization_members (
  organization_id uuid not null references organizations (id) on delete cascade,
  user_id uuid not null references profiles (id) on delete cascade,
  role customer_role not null,
  created_at timestamptz not null default now(),
  primary key (organization_id, user_id)
);

-- A workspace is where development work lives (D-30): a customer engagement, or an internal product.
-- Engagements always belong to an organization; internal products never do.
create table workspaces (
  id uuid primary key default gen_random_uuid(),
  kind workspace_kind not null,
  organization_id uuid references organizations (id),
  key text not null unique check (key ~ '^[A-Z][A-Z0-9]{1,9}$'),
  name text not null,
  description text,
  is_demo boolean not null default false,
  created_at timestamptz not null default now(),
  check ((kind = 'engagement') = (organization_id is not null))
);

-- Contractors see only the workspaces they're assigned to.
create table workspace_members (
  workspace_id uuid not null references workspaces (id) on delete cascade,
  user_id uuid not null references profiles (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (workspace_id, user_id)
);

-- ---------- Access helpers (security definer so policies can call them without recursion) ----------

create or replace function current_studio_role() returns studio_role
language sql stable security definer set search_path = public as $$
  select role from studio_members where user_id = auth.uid() and active
$$;

-- Staff with company-wide scope: every active studio role except contractor.
create or replace function is_staff() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce(current_studio_role() is not null and current_studio_role() <> 'contractor', false)
$$;

create or replace function has_studio_role(roles studio_role[]) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce(current_studio_role() = any (roles), false)
$$;

create or replace function is_founder_or_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select has_studio_role(array['founder', 'studio_admin']::studio_role[])
$$;

-- MFA verified in this session (Supabase sets aal2 after a second factor).
create or replace function session_mfa_verified() returns boolean
language sql stable as $$
  select coalesce(auth.jwt() ->> 'aal', 'aal1') = 'aal2'
$$;

-- Studio-side access to a workspace: staff, or a contractor assigned to it.
create or replace function can_work_in(ws uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select is_staff() or (
    current_studio_role() = 'contractor'
    and exists (select 1 from workspace_members m where m.workspace_id = ws and m.user_id = auth.uid())
  )
$$;

-- Customer-side access: only engagement workspaces of an organization the user belongs to.
create or replace function is_customer_of(ws uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from workspaces w
    join organization_members om on om.organization_id = w.organization_id
    where w.id = ws and w.kind = 'engagement' and om.user_id = auth.uid()
  )
$$;

-- ---------- Row-level security ----------

alter table studio_settings enable row level security;
alter table profiles enable row level security;
alter table studio_members enable row level security;
alter table organizations enable row level security;
alter table organization_members enable row level security;
alter table workspaces enable row level security;
alter table workspace_members enable row level security;

-- Branding is shown to everyone signed in (the portal needs it); only founder or admin change it.
create policy settings_read on studio_settings for select to authenticated using (true);
create policy settings_write on studio_settings for update to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

create policy profiles_read on profiles for select to authenticated using (id = auth.uid() or is_staff());
create policy profiles_update_self on profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

create policy members_read on studio_members for select to authenticated using (is_staff() or user_id = auth.uid());
create policy members_write on studio_members for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

create policy orgs_read on organizations for select to authenticated
  using (is_staff() or exists (select 1 from organization_members om where om.organization_id = id and om.user_id = auth.uid()));
create policy orgs_write on organizations for insert to authenticated with check (is_staff());
create policy orgs_update on organizations for update to authenticated using (is_staff()) with check (is_staff());

create policy org_members_read on organization_members for select to authenticated
  using (is_staff() or user_id = auth.uid());
create policy org_members_write on organization_members for all to authenticated using (is_staff()) with check (is_staff());

create policy workspaces_read on workspaces for select to authenticated using (can_work_in(id) or is_customer_of(id));
create policy workspaces_insert on workspaces for insert to authenticated with check (is_staff());
create policy workspaces_update on workspaces for update to authenticated using (is_staff()) with check (is_staff());

create policy ws_members_read on workspace_members for select to authenticated using (is_staff() or user_id = auth.uid());
create policy ws_members_write on workspace_members for all to authenticated using (is_founder_or_admin()) with check (is_founder_or_admin());

-- ---------- Audit log (append-only, redacted) ----------

create table audit_log (
  id bigint generated always as identity primary key,
  at timestamptz not null default now(),
  actor uuid,
  table_name text not null,
  row_id text,
  action text not null check (action in ('INSERT', 'UPDATE', 'DELETE')),
  old_row jsonb,
  new_row jsonb
);

-- Keys whose values never reach the audit log, at any depth of a JSON object.
create or replace function redact_jsonb(j jsonb) returns jsonb
language plpgsql immutable as $$
declare k text; v jsonb; result jsonb := '{}';
begin
  if j is null or jsonb_typeof(j) <> 'object' then return j; end if;
  for k, v in select * from jsonb_each(j) loop
    if k ~* '(secret|token|password|passwd|api_?key|credential|private_?key|card_?number|routing|account_?number)' then
      result := result || jsonb_build_object(k, '[redacted]');
    elsif jsonb_typeof(v) = 'object' then
      result := result || jsonb_build_object(k, redact_jsonb(v));
    else
      result := result || jsonb_build_object(k, v);
    end if;
  end loop;
  return result;
end $$;

create or replace function audit_row() returns trigger
language plpgsql security definer set search_path = public as $$
declare o jsonb; n jsonb; rid text;
begin
  if tg_op <> 'INSERT' then o := redact_jsonb(to_jsonb(old)); end if;
  if tg_op <> 'DELETE' then n := redact_jsonb(to_jsonb(new)); end if;
  rid := coalesce(n ->> 'id', o ->> 'id', n ->> 'user_id', o ->> 'user_id');
  insert into audit_log (actor, table_name, row_id, action, old_row, new_row)
  values (auth.uid(), tg_table_name, rid, tg_op, o, n);
  return coalesce(new, old);
end $$;

create or replace function attach_audit(t regclass) returns void language plpgsql as $$
begin
  execute format('create trigger audit_%s after insert or update or delete on %s for each row execute function audit_row()',
    replace(t::text, '.', '_'), t);
end $$;

select attach_audit(t) from unnest(array[
  'studio_settings', 'profiles', 'studio_members', 'organizations', 'organization_members', 'workspaces', 'workspace_members'
]::regclass[]) t;

alter table audit_log enable row level security;
create policy audit_read on audit_log for select to authenticated using (is_founder_or_admin());
-- No insert, update or delete policy: only the trigger writes, and nobody rewrites history.

-- ---------- Outbox: at-least-once delivery, idempotent effects (D-19) ----------

create type outbox_status as enum ('pending', 'processing', 'done', 'failed');

create table outbox_events (
  id uuid primary key default gen_random_uuid(),
  event_type text not null,
  workspace_id uuid references workspaces (id),
  payload jsonb not null default '{}',
  idempotency_key text not null unique,
  status outbox_status not null default 'pending',
  attempts int not null default 0,
  next_attempt_at timestamptz not null default now(),
  last_error text,
  created_at timestamptz not null default now(),
  processed_at timestamptz
);
create index outbox_pending on outbox_events (next_attempt_at) where status in ('pending', 'failed');

-- Emit an event inside the caller's transaction. A repeat with the same key is a no-op.
create or replace function emit_event(p_type text, p_workspace uuid, p_payload jsonb, p_key text) returns void
language sql security definer set search_path = public as $$
  insert into outbox_events (event_type, workspace_id, payload, idempotency_key)
  values (p_type, p_workspace, p_payload, p_key)
  on conflict (idempotency_key) do nothing
$$;

alter table outbox_events enable row level security;
create policy outbox_read on outbox_events for select to authenticated using (is_founder_or_admin());
-- Only the worker (service role, which bypasses row security) claims and updates events.

grant select, insert, update, delete on all tables in schema public to authenticated;
revoke all on all tables in schema public from anon;
revoke insert, update, delete on audit_log from authenticated;
revoke insert, update, delete on outbox_events from authenticated;
grant usage on all sequences in schema public to authenticated;
