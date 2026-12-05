import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getWorkspace, getTask, taskFacets } from '@/lib/data';
import { PageHeader, Panel, StatusBadge, Badge, Button, ButtonLink, Field, Input, Textarea, Select, Minutes, EmptyState, Notice, STATUS_LABEL } from '@/components/ui';
import { Flash } from '@/components/flash';
import { updateTask, setStatus, acceptTask, addDependency, removeDependency, addEvidence, verifyEvidence, addCodeRef } from '../../../../actions';

type Props = { params: Promise<{ key: string; ref: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };

const EVIDENCE_KINDS = [['test_run', 'Test run'], ['screenshot', 'Screenshot'], ['preview_link', 'Preview link'], ['pull_request', 'Pull request'], ['commit', 'Commit'], ['deployment', 'Deployment'], ['note', 'Note']] as const;

export async function generateMetadata({ params }: Props) { const { ref } = await params; return { title: ref }; }

export default async function TaskPage({ params, searchParams }: Props) {
  const { key, ref } = await params;
  const { me, session } = await studioCtx();
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const [detail, facets] = await Promise.all([getTask(q, ws.id, ref), taskFacets(q, ws.id)]);
    return detail ? { ws, ...detail, facets } : null;
  });
  if (!data) notFound();
  const { task: t, requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals, facets } = data;
  const here = `/studio/products/${key}/tasks/${ref}`;
  const hidden = <><input type="hidden" name="ws" value={key} /><input type="hidden" name="ref" value={ref} /><input type="hidden" name="back" value={here} /></>;
  const verified = evidence.filter(e => e.verified_at).length;
  const isFounder = me.role === 'founder';
  const canAccept = isFounder && verified > 0 && !['accepted', 'released'].includes(t.status);

  return (
    <>
      <PageHeader title={t.title} eyebrow={<Link href={`/studio/products/${key}`} className="hover:text-ink">{data.ws.name} / <span className="font-mono">{t.ref}</span></Link>}
        actions={<ButtonLink href={`${here}/assign`} kind="primary">Generate assignment</ButtonLink>}>
        <span className="flex flex-wrap items-center gap-2">
          <StatusBadge status={t.status} />
          <span>P{t.priority}</span>
          {t.module && <span>· {t.module}</span>}
          {t.release_name && <span>· {t.release_version === 'later' ? 'Later' : `${t.release_version} ${t.release_name}`}</span>}
          {t.security_critical && <Badge tone="danger">Security-critical</Badge>}
          {t.open_dependencies > 0 && <Badge tone="warn">Waiting on {t.open_dependencies} task{t.open_dependencies > 1 ? 's' : ''}</Badge>}
        </span>
      </PageHeader>
      <Flash searchParams={searchParams} />

      <div className="grid gap-5 p-6 lg:grid-cols-[minmax(0,1fr)_320px] lg:p-8">
        <div className="space-y-5">
          <Panel title="Task">
            <form action={updateTask} className="grid gap-3 md:grid-cols-2">
              {hidden}
              <div className="md:col-span-2"><Field label="Title"><Input name="title" defaultValue={t.title} required maxLength={200} /></Field></div>
              <div className="md:col-span-2"><Field label="Description"><Textarea name="description" rows={3} defaultValue={t.description ?? ''} /></Field></div>
              <div className="md:col-span-2"><Field label="Business justification" hint="Who it helps and why it's worth building."><Textarea name="business_justification" rows={2} defaultValue={t.business_justification ?? ''} /></Field></div>
              <div className="md:col-span-2"><Field label="Acceptance criteria" hint="Each line should be something a person can check."><Textarea name="acceptance_criteria" rows={4} defaultValue={t.acceptance_criteria ?? ''} /></Field></div>
              <Field label="Implementation requirements"><Textarea name="implementation_notes" rows={3} defaultValue={t.implementation_notes ?? ''} /></Field>
              <Field label="Security and data integrity"><Textarea name="security_notes" rows={3} defaultValue={t.security_notes ?? ''} /></Field>
              <Field label="Module"><Input name="module" defaultValue={t.module ?? ''} list="modules" /></Field>
              <Field label="Target release">
                <Select name="target_release_id" defaultValue={t.target_release_id ?? ''}>
                  <option value="">None (standing principle)</option>
                  {facets.releases.map(r => <option key={r.id} value={r.id}>{r.version === 'later' ? 'Later' : `${r.version} ${r.name}`}</option>)}
                </Select>
              </Field>
              <Field label="Priority"><Select name="priority" defaultValue={String(t.priority)}><option value="1">P1</option><option value="2">P2</option><option value="3">P3</option></Select></Field>
              <Field label="Business impact" hint="1 low, 5 high"><Select name="business_impact" defaultValue={String(t.business_impact)}>{[1, 2, 3, 4, 5].map(n => <option key={n}>{n}</option>)}</Select></Field>
              <div className="grid grid-cols-2 gap-3 md:col-span-2 md:grid-cols-4">
                <Field label="Your time, estimate (min)"><Input name="est_founder_minutes" inputMode="numeric" defaultValue={t.est_founder_minutes ?? ''} /></Field>
                <Field label="Engineering, estimate (min)"><Input name="est_engineering_minutes" inputMode="numeric" defaultValue={t.est_engineering_minutes ?? ''} /></Field>
                <Field label="Your time, actual (min)"><Input name="actual_founder_minutes" inputMode="numeric" defaultValue={t.actual_founder_minutes ?? ''} /></Field>
                <Field label="Engineering, actual (min)"><Input name="actual_engineering_minutes" inputMode="numeric" defaultValue={t.actual_engineering_minutes ?? ''} /></Field>
              </div>
              <label className="flex items-center gap-2 text-sm md:col-span-2"><input type="checkbox" name="security_critical" defaultChecked={t.security_critical} className="accent-[var(--accent)]" /> Security-critical (can&apos;t be deferred)</label>
              <datalist id="modules">{facets.modules.map(m => <option key={m.module} value={m.module} />)}</datalist>
              <div className="md:col-span-2"><Button kind="primary">Save task</Button></div>
            </form>
          </Panel>

          <Panel title={`Evidence · ${verified} verified of ${evidence.length}`}>
            {evidence.length === 0
              ? <EmptyState title="No evidence yet">Add test output, screenshots, preview links or pull requests. A task can&apos;t be accepted without at least one verified piece.</EmptyState>
              : <ul className="mb-4 divide-y divide-line rounded-md border border-line">
                  {evidence.map(e => (
                    <li key={e.id} className="flex items-start gap-3 px-3 py-2.5 text-sm">
                      <div className="min-w-0 flex-1">
                        <div className="flex flex-wrap items-center gap-1.5">
                          <Badge>{e.kind.replace('_', ' ')}</Badge>
                          {e.submitted_via === 'agent_manual' && <Badge tone="warn">Agent report</Badge>}
                          {e.verified_at ? <Badge tone="ok">Verified by {e.verifier ?? 'staff'}</Badge> : <Badge tone="neutral">Unverified</Badge>}
                        </div>
                        <p className="mt-1 whitespace-pre-wrap break-words">{e.summary}</p>
                        {e.url && <a href={e.url} target="_blank" rel="noreferrer" className="text-xs text-accent">{e.url}</a>}
                        <div className="mt-0.5 text-xs text-faint">{e.submitter ?? 'Unknown'} · {new Date(e.created_at).toLocaleString()}</div>
                      </div>
                      {!e.verified_at && (
                        <form action={verifyEvidence}>{hidden}<input type="hidden" name="id" value={e.id} /><Button title="Confirm you checked this yourself">Verify</Button></form>
                      )}
                    </li>
                  ))}
                </ul>}
            <form action={addEvidence} className="grid gap-2 md:grid-cols-[140px_1fr_1fr_auto]">
              {hidden}
              <Select name="kind" aria-label="Kind">{EVIDENCE_KINDS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</Select>
              <Input name="summary" placeholder="What it shows" required aria-label="Summary" />
              <Input name="url" placeholder="https://… (optional)" aria-label="Link" />
              <Button>Add</Button>
            </form>
          </Panel>

          <Panel title={`Source requirements · ${requirements.length}`}>
            {requirements.length === 0 ? <p className="text-sm text-muted">Not linked to spec requirements. Build-plan tasks reference sections instead: {t.source_section ?? '—'}.</p> : (
              <ul className="space-y-1.5 text-sm">
                {requirements.map(r => (
                  <li key={r.ref} className="flex gap-2">
                    <span className="shrink-0 font-mono text-xs text-muted">{r.ref}</span>
                    <span className="min-w-0 flex-1">{r.title} {r.security_critical && <Badge tone="danger">Security</Badge>}</span>
                    <span className="shrink-0 text-xs text-faint">{r.source_doc.replace('docs/', '')}:{r.source_line}</span>
                  </li>
                ))}
              </ul>
            )}
          </Panel>
        </div>

        <div className="space-y-5">
          <Panel title="Status">
            <form action={setStatus} className="space-y-2">
              {hidden}
              <Select name="status" defaultValue={['accepted', 'released'].includes(t.status) ? 'backlog' : t.status} aria-label="Status">
                {Object.entries(STATUS_LABEL).filter(([v]) => !['accepted', 'released'].includes(v)).map(([v, l]) => <option key={v} value={v}>{l}</option>)}
              </Select>
              <Input name="blocked_reason" placeholder="If blocked: what's in the way" defaultValue={t.blocked_reason ?? ''} aria-label="Blocked reason" />
              <Button className="w-full">Update status</Button>
            </form>
            <div className="mt-4 border-t border-line pt-4">
              <div className="mb-2 text-xs font-medium text-muted">Founder acceptance</div>
              {['accepted', 'released'].includes(t.status) ? <Notice tone="ok">{STATUS_LABEL[t.status]}.</Notice>
                : !isFounder ? <p className="text-xs text-muted">Only the founder can accept a task.</p>
                : verified === 0 ? <p className="text-xs text-muted">Needs at least one piece of verified evidence first.</p>
                : session.aal !== 'aal2' ? <p className="text-xs text-muted">Needs an MFA-verified session. Sign in again with MFA.</p>
                : null}
              {canAccept && session.aal === 'aal2' && (
                <form action={acceptTask} className="space-y-2">{hidden}
                  <Input name="note" placeholder="Note (optional)" aria-label="Acceptance note" />
                  <Button kind="primary" className="w-full">Accept task</Button>
                </form>
              )}
            </div>
          </Panel>

          <Panel title="Estimates">
            <dl className="grid grid-cols-2 gap-y-1 text-sm">
              <dt className="text-muted">Your time</dt><dd className="text-right"><Minutes m={t.est_founder_minutes} /> <span className="text-faint">/ <Minutes m={t.actual_founder_minutes} /></span></dd>
              <dt className="text-muted">Engineering</dt><dd className="text-right"><Minutes m={t.est_engineering_minutes} /> <span className="text-faint">/ <Minutes m={t.actual_engineering_minutes} /></span></dd>
            </dl>
            <p className="mt-2 text-xs text-faint">Estimate / actual. Engineering is mostly agent time; your time is review and decisions.</p>
          </Panel>

          <Panel title="Dependencies">
            {dependsOn.length === 0 ? <p className="text-sm text-muted">Doesn&apos;t wait on anything.</p> : (
              <ul className="space-y-1.5 text-sm">{dependsOn.map(d => (
                <li key={d.id} className="flex items-center gap-2">
                  <Link href={`/studio/products/${key}/tasks/${d.ref}`} className="min-w-0 flex-1 truncate hover:text-accent"><span className="font-mono text-xs text-muted">{d.ref}</span> {d.title}</Link>
                  <StatusBadge status={d.status} />
                  <form action={removeDependency}>{hidden}<input type="hidden" name="depends_on_id" value={d.id} /><button className="text-xs text-faint hover:text-danger" aria-label={`Remove dependency on ${d.ref}`}>×</button></form>
                </li>))}</ul>
            )}
            <form action={addDependency} className="mt-3 flex gap-2">{hidden}<Input name="depends_on" placeholder="Task ID, e.g. S1-06" aria-label="Depends on" /><Button>Add</Button></form>
            {dependents.length > 0 && <div className="mt-3 border-t border-line pt-3 text-xs text-muted">Unblocks: {dependents.map(d => <Link key={d.id} href={`/studio/products/${key}/tasks/${d.ref}`} className="mr-2 font-mono hover:text-accent">{d.ref}</Link>)}</div>}
          </Panel>

          <Panel title="Code">
            {codeRefs.length > 0 && <ul className="mb-3 space-y-1 text-sm">{codeRefs.map(c => (
              <li key={c.id} className="flex gap-2"><span className="w-20 shrink-0 text-xs text-muted">{c.kind.replace('_', ' ')}</span>{c.url ? <a href={c.url} target="_blank" rel="noreferrer" className="truncate text-accent">{c.value}</a> : <span className="truncate font-mono text-xs">{c.value}</span>}</li>))}</ul>}
            <form action={addCodeRef} className="grid gap-2">{hidden}
              <Select name="kind" aria-label="Reference kind"><option value="branch">Branch</option><option value="commit">Commit</option><option value="pull_request">Pull request</option><option value="repository">Repository</option></Select>
              <Input name="value" placeholder="Name, hash or number" aria-label="Reference" />
              <Input name="url" placeholder="https://github.com/… (optional)" aria-label="Link" />
              <Button>Add reference</Button>
            </form>
          </Panel>

          <Panel title={`Assignments · ${assignments.length}`}>
            {assignments.length === 0 ? <p className="text-sm text-muted">None generated yet.</p> : (
              <ul className="space-y-1.5 text-sm">{assignments.map(a => (
                <li key={a.id}><Link href={`${here}/assign?v=${a.version}`} className="flex items-center gap-2 hover:text-accent"><span className="font-mono text-xs text-muted">v{a.version}</span><span className="flex-1">{a.agent}</span><Badge>{a.status.replace('_', ' ')}</Badge></Link></li>))}</ul>
            )}
          </Panel>

          <Panel title="Approval history">
            {approvals.length === 0 ? <p className="text-sm text-muted">No approvals recorded.</p> : (
              <ul className="space-y-1.5 text-xs">{approvals.map(a => (
                <li key={a.id}><span className={a.decision === 'approved' ? 'text-ok' : 'text-danger'}>{a.decision}</span> · {a.kind.replace('_', ' ')} by {a.approver} ({a.authority}) · {new Date(a.created_at).toLocaleString()}{a.note && <div className="text-muted">{a.note}</div>}</li>))}</ul>
            )}
          </Panel>
        </div>
      </div>
    </>
  );
}
