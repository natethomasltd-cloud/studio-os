-- Studio OS 0005 — provisional estimates.
-- Studio OS may propose rough estimates for unestimated tasks so Available Time has something to work with.
-- Proposed numbers are flagged provisional until a person saves or confirms them.

alter table tasks add column estimate_provisional boolean not null default false;

-- Fills estimates only where none exist, from the task's size (linked requirements) and risk (security).
-- Standing principles (no release) and Later work are left alone. Returns how many tasks were estimated.
create or replace function propose_estimates(p_workspace uuid) returns int
language plpgsql security invoker as $$
declare n int;
begin
  if not is_founder_or_admin() then
    raise exception 'Only the founder or an admin can propose estimates' using errcode = 'insufficient_privilege';
  end if;
  with sized as (
    select t.id,
      (select count(*) from task_requirements tr where tr.task_id = t.id) as reqs,
      t.security_critical as sec
    from tasks t join releases r on r.id = t.target_release_id
    where t.workspace_id = p_workspace and r.version <> 'later'
      and t.est_founder_minutes is null and t.est_engineering_minutes is null
      and t.status in ('backlog', 'ready')
  )
  update tasks t set
    est_engineering_minutes = least(600, 30 + s.reqs * 20 + case when s.sec then 60 else 0 end),
    est_founder_minutes = least(60, (10 + s.reqs * 2 + case when s.sec then 10 else 0 end) / 5 * 5),
    estimate_provisional = true
  from sized s where t.id = s.id;
  get diagnostics n = row_count;
  return n;
end $$;
grant execute on function propose_estimates(uuid) to authenticated;

drop function recommend_tasks(uuid, int, int);

-- Views capture their column list when created, so the readiness view is rebuilt to include the new column.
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
  -- The current release is the earliest one not yet released; its work ranks first.
  left join lateral (select min(version) version from releases where workspace_id = p_workspace and status <> 'released' and version <> 'later') cur on true
  where r.workspace_id = p_workspace
    and r.status in ('backlog', 'ready', 'review', 'testing')
    and r.open_dependencies = 0
    and r.est_founder_minutes is not null
    and r.est_founder_minutes <= p_minutes
  order by score desc, r.est_founder_minutes desc
  limit p_limit
$$;
grant execute on function recommend_tasks(uuid, int, int) to authenticated;
