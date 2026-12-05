import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, listTasks, taskFacets, type TaskFilter } from '@/lib/data';
import { PageHeader, Table, Th, Td, StatusBadge, PriorityMark, Badge, Minutes, Select, Input, Button, ButtonLink, EmptyState, Field, Textarea, STATUS_LABEL } from '@/components/ui';
import { Flash } from '@/components/flash';
import { createTask } from '../../actions';

type SP = Promise<Record<string, string | string[] | undefined>>;

export default async function Backlog({ params, searchParams }: { params: Promise<{ key: string }>; searchParams: SP }) {
  const { key } = await params;
  const sp = await searchParams;
  const s = (k: string) => (typeof sp[k] === 'string' && sp[k] ? (sp[k] as string) : undefined);
  const filter: TaskFilter = { status: s('status') ?? 'open', module: s('module'), release: s('release'), q: s('q'), security: s('security') === '1', ready: s('ready') === '1', sort: s('sort') };
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const [tasks, facets] = await Promise.all([listTasks(q, ws.id, filter), taskFacets(q, ws.id)]);
    return { ws, tasks, facets };
  });
  if (!data) notFound();
  const { ws, tasks, facets } = data;
  const total = Object.values(facets.counts).reduce((a, b) => a + b, 0);

  return (
    <>
      <PageHeader title={`${ws.name} backlog`} eyebrow="Product Development"
        actions={<ButtonLink href={`/studio/products/${key}/available-time`} kind="primary">What can I do now?</ButtonLink>}>
        Every requirement in the master spec and amendments is in here, grouped into {total} tasks. Nothing counts as done until it has verified evidence and your acceptance.
      </PageHeader>
      <Flash searchParams={searchParams} />
      <div className="space-y-4 p-6 lg:p-8">
        <form className="flex flex-wrap items-end gap-2" role="search">
          <div className="w-56"><Input name="q" placeholder="Search title or ID" defaultValue={filter.q} aria-label="Search" /></div>
          <Select name="status" defaultValue={filter.status} aria-label="Status" className="w-40">
            <option value="open">Open ({total - (facets.counts.accepted ?? 0) - (facets.counts.released ?? 0) - (facets.counts.deferred ?? 0)})</option>
            <option value="">All statuses ({total})</option>
            {Object.entries(STATUS_LABEL).map(([v, l]) => <option key={v} value={v}>{l} ({facets.counts[v] ?? 0})</option>)}
          </Select>
          <Select name="release" defaultValue={filter.release ?? ''} aria-label="Release" className="w-48">
            <option value="">All releases</option>
            {facets.releases.map(r => <option key={r.id} value={r.version}>{r.version === 'later' ? 'Later' : `${r.version} ${r.name}`}</option>)}
          </Select>
          <Select name="module" defaultValue={filter.module ?? ''} aria-label="Module" className="w-48">
            <option value="">All modules</option>
            {facets.modules.map(m => <option key={m.module} value={m.module}>{m.module} ({m.n})</option>)}
          </Select>
          <Select name="sort" defaultValue={filter.sort ?? ''} aria-label="Sort" className="w-40">
            <option value="">Sort: what&apos;s next</option><option value="ref">Sort: ID</option><option value="module">Sort: module</option>
          </Select>
          <label className="flex h-9 items-center gap-1.5 text-sm text-muted"><input type="checkbox" name="ready" value="1" defaultChecked={filter.ready} className="accent-[var(--accent)]" /> Ready now</label>
          <label className="flex h-9 items-center gap-1.5 text-sm text-muted"><input type="checkbox" name="security" value="1" defaultChecked={filter.security} className="accent-[var(--accent)]" /> Security-critical</label>
          <Button>Filter</Button>
          <Link href={`/studio/products/${key}`} className="flex h-9 items-center px-2 text-sm text-muted hover:text-ink">Reset</Link>
        </form>

        <details className="rounded-lg border border-line bg-surface">
          <summary className="cursor-pointer px-4 py-2.5 text-sm font-medium">New task</summary>
          <form action={createTask} className="grid gap-3 border-t border-line p-4 md:grid-cols-4">
            <input type="hidden" name="ws" value={key} /><input type="hidden" name="back" value={`/studio/products/${key}`} />
            <div className="md:col-span-2"><Field label="Title"><Input name="title" required maxLength={200} /></Field></div>
            <Field label="Module"><Input name="module" list="modules" /></Field>
            <Field label="Priority"><Select name="priority" defaultValue="2"><option value="1">P1</option><option value="2">P2</option><option value="3">P3</option></Select></Field>
            <div className="md:col-span-4"><Field label="Description"><Textarea name="description" rows={3} /></Field></div>
            <datalist id="modules">{facets.modules.map(m => <option key={m.module} value={m.module} />)}</datalist>
            <div><Button kind="primary">Create task</Button></div>
          </form>
        </details>

        {tasks.length === 0 ? <EmptyState title="No tasks match these filters">Try All statuses, or clear the search.</EmptyState> : (
          <div className="rounded-lg border border-line bg-surface">
            <Table>
              <thead><tr><Th>ID</Th><Th>Task</Th><Th>Status</Th><Th>Release</Th><Th className="text-right">Your time</Th><Th className="text-right">Engineering</Th><Th>Readiness</Th></tr></thead>
              <tbody>
                {tasks.map(t => (
                  <tr key={t.id} className="hover:bg-surface-2">
                    <Td className="whitespace-nowrap font-mono text-xs text-muted"><PriorityMark p={t.priority} /> {t.ref}</Td>
                    <Td>
                      <Link href={`/studio/products/${key}/tasks/${t.ref}`} className="font-medium hover:text-accent">{t.title}</Link>
                      <div className="mt-0.5 flex flex-wrap items-center gap-1.5 text-xs text-muted">
                        {t.module && <span>{t.module}</span>}
                        {t.requirement_count > 0 && <span>· {t.requirement_count} requirement{t.requirement_count > 1 ? 's' : ''}</span>}
                        {t.security_critical && <Badge tone="danger">Security</Badge>}
                      </div>
                    </Td>
                    <Td><StatusBadge status={t.status} /></Td>
                    <Td className="whitespace-nowrap text-xs text-muted">{t.release_version === 'later' ? 'Later' : t.release_version ? `${t.release_version}` : 'Principle'}</Td>
                    <Td className="text-right text-xs"><Minutes m={t.est_founder_minutes} /></Td>
                    <Td className="text-right text-xs"><Minutes m={t.est_engineering_minutes} /></Td>
                    <Td className="whitespace-nowrap text-xs">
                      {t.status === 'blocked' ? <span className="text-danger">Blocked</span>
                        : t.open_dependencies > 0 ? <span className="text-warn">Waiting on {t.open_dependencies}</span>
                        : ['backlog', 'ready'].includes(t.status) ? <span className="text-ok">Ready</span> : <span className="text-faint">—</span>}
                      {t.unblocks > 0 && <span className="ml-1 text-faint">· unblocks {t.unblocks}</span>}
                    </Td>
                  </tr>
                ))}
              </tbody>
            </Table>
            {tasks.length === 500 && <div className="p-3 text-xs text-muted">Showing the first 500. Narrow the filters to see the rest.</div>}
          </div>
        )}
      </div>
    </>
  );
}
