-- Isolation and integrity check for schema-draft.sql, on two fictional churches. Run with ON_ERROR_STOP;
-- every expectation raises if it fails. Usage: see products/missionform/README.md.
insert into churches (id, slug, name) values
  ('10000000-0000-4000-8000-000000000001', 'riverbend', 'Riverbend Church (fictional)'),
  ('10000000-0000-4000-8000-000000000002', 'cedar-hill', 'Cedar Hill Church (fictional)');
insert into people (id, church_id, user_id, display_name) values
  ('20000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001', 'Riverbend Admin (fictional)'),
  ('20000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002', 'Cedar Hill Admin (fictional)');
insert into church_memberships (church_id, person_id, role) values
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000001', 'church_admin'),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000002', 'church_admin');
insert into ministries (id, church_id, name, safeguarding) values
  ('40000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000001', 'Next Gen', true),
  ('40000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000002', 'First Impressions', false);
insert into knowledge_records (id, church_id, category, title) values
  ('50000000-0000-4000-8000-000000000001', '10000000-0000-4000-8000-000000000001', 'safeguarding', 'Check-in and pickup');
insert into knowledge_revisions (church_id, record_id, revision, body, origin, status, approved_by, approved_at) values
  ('10000000-0000-4000-8000-000000000001', '50000000-0000-4000-8000-000000000001', 1, '{"text":"v1"}', 'authored', 'approved', '20000000-0000-4000-8000-000000000001', now());

-- Act as Riverbend's admin.
set role authenticated;
set request.jwt.claims = '{"sub":"30000000-0000-4000-8000-000000000001"}';

do $$
declare n int;
begin
  select count(*) into n from churches;            if n <> 1 then raise exception 'read: saw % churches', n; end if;
  select count(*) into n from ministries;          if n <> 1 then raise exception 'read: saw % ministries', n; end if;
  select count(*) into n from people;              if n <> 1 then raise exception 'read: saw % people', n; end if;
  -- write into the other church
  begin
    insert into ministries (church_id, name) values ('10000000-0000-4000-8000-000000000002', 'Injected');
    raise exception 'write: cross-church insert succeeded';
  exception when insufficient_privilege then null; end;
  -- update and delete in the other church touch nothing
  update ministries set name = 'Hijacked' where id = '40000000-0000-4000-8000-000000000002';
  get diagnostics n = row_count; if n <> 0 then raise exception 'update: changed % rows', n; end if;
  delete from ministries where id = '40000000-0000-4000-8000-000000000002';
  get diagnostics n = row_count; if n <> 0 then raise exception 'delete: removed % rows', n; end if;
  -- approved knowledge is immutable
  begin
    update knowledge_revisions set body = '{"text":"edited"}' where record_id = '50000000-0000-4000-8000-000000000001';
    raise exception 'immutability: approved revision was edited';
  exception when raise_exception then
    if sqlerrm not like 'approved knowledge revisions are immutable%' then raise; end if;
  end;
  raise notice 'schema-check: isolation (read, insert, update, delete) and knowledge immutability hold';
end $$;
reset role;
