-- Studio OS 0004 — clearer recommendation reason for tasks that need none of the founder's time.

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
      case when r.est_founder_minutes = 0 then 'agent work: just send the assignment' else 'about ' || r.est_founder_minutes || ' min of your time' end) as reason
  from task_readiness r
  where r.workspace_id = p_workspace
    and r.status in ('backlog', 'ready', 'review', 'testing')
    and r.open_dependencies = 0
    and r.est_founder_minutes is not null
    and r.est_founder_minutes <= p_minutes
  order by score desc, r.est_founder_minutes desc
  limit p_limit
$$;
