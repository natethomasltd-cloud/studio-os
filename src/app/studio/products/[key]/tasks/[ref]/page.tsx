import Link from 'next/link';
import { notFound } from 'next/navigation';
import { Target, Gauge, ListChecks, Timer, BadgeCheck, GitBranch, Rocket, FileSearch, Bot, Code2, BookOpen, History, Pencil, ArrowRight, Plus, ExternalLink, Bug, PencilRuler, Scale } from 'lucide-react';
import type { ReactNode } from 'react';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getWorkspace, getTask, taskFacets } from '@/lib/data';
import { Bento, Cell, Pill, Dot, Gate, Impact, TimeSplit, DependencyFlow, SecurityFlag, STATUS_COLOR } from '@/components/cells';
import { Button, ButtonLink, Field, Input, Textarea, Select, STATUS_LABEL, cx } from '@/components/ui';
import { Flash } from '@/components/flash';
import { updateTask, setStatus, acceptTask, addDependency, removeDependency, addEvidence, verifyEvidence, addCodeRef, confirmEstimate, addCriterion, decideCriterion, refineTask, reportDefect, updateDefect } from '../../../../actions';

type Props = { params: Promise<{ key: string; ref: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };

const FLOW = ['backlog', 'ready', 'in_development', 'review', 'testing', 'accepted', 'released'] as const;
const EVIDENCE_KINDS = [['test_run', 'Test run'], ['screenshot', 'Screenshot'], ['preview_link', 'Preview link'], ['pull_request', 'Pull request'], ['commit', 'Commit'], ['deployment', 'Deployment'], ['note', 'Note']] as const;

export async function generateMetadata({ params }: Props) { const { ref } = await params; return { title: ref }; }

const SEVERITY_TONE: Record<string, 'danger' | 'warn' | undefined> = { critical: 'danger', high: 'danger', medium: 'warn' };

function Edit({ label = 'Edit', children }: { label?: string; children: ReactNode }) {
  return (
    <details className="group">
      <summary className="inline-flex h-7 cursor-pointer items-center gap-1 rounded-md px-2 text-xs text-muted hover:bg-surface-3 hover:text-ink"><Pencil size={12} />{label}</summary>
      <div className="mt-3 border-t border-line pt-3">{children}</div>
    </details>
  );
}

export default async function TaskWorkspace({ params, searchParams }: Props) {
  const { key, ref } = await params;
  const { me, session } = await studioCtx();
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const [detail, facets] = await Promise.all([getTask(q, ws.id, ref), taskFacets(q, ws.id)]);
    return detail ? { ws, ...detail, facets } : null;
  });
  if (!data) notFound();
  const { task: t, requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals, criteria: crit, defects, standards, facets } = data;
  const base = `/studio/products/${key}`;
  const here = `${base}/tasks/${ref}`;
  const H = () => <><input type="hidden" name="ws" value={key} /><input type="hidden" name="ref" value={ref} /><input type="hidden" name="back" value={here} /></>;
  const verified = evidence.filter(e => e.verified_at).length;
  const done = ['accepted', 'released'].includes(t.status);
  const isFounder = me.role === 'founder';
  const stepIdx = FLOW.indexOf(t.status as (typeof FLOW)[number]);
  const metCount = crit.filter(c => c.status === 'met').length;
  const allMet = metCount === crit.length;
  const verifiedEvidence = evidence.filter(e => e.verified_at);
  const openDefects = defects.filter(d => ['open', 'fixing'].includes(d.status));
  const provisional = (t as unknown as { estimate_provisional: boolean }).estimate_provisional;
  const latest = assignments[0];
  const release = facets.releases.find(r => r.id === t.target_release_id);

  return (
    <>
      <header className="px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <Link href={base} className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint hover:text-ink">{data.ws.name} · <span className="font-mono normal-case tracking-normal">{t.ref}</span></Link>
        <div className="mt-1 flex flex-wrap items-start justify-between gap-4">
          <h1 className="max-w-4xl font-display text-[26px] font-semibold leading-tight tracking-[-0.015em]">{t.title}</h1>
          <ButtonLink href={`${here}/assign`} kind="primary" className="h-10 px-4"><Bot size={15} />Generate assignment</ButtonLink>
        </div>
        <div className="mt-3 flex flex-wrap items-center gap-2">
          <Pill tone={t.status === 'blocked' ? 'danger' : done ? 'ok' : ['review', 'testing'].includes(t.status) ? 'warn' : 'accent'}>{STATUS_LABEL[t.status]}</Pill>
          <Pill>P{t.priority}</Pill>
          {t.needs_refinement && <Pill tone="warn">Draft · needs refinement</Pill>}
          {t.module && <Pill>{t.module}</Pill>}
          {t.epic_ref && <Link href={`${base}?view=list&epic=${t.epic_ref}`}><Pill>{t.epic_ref} {t.epic_title}</Pill></Link>}
          {release && <Pill>{release.version === 'later' ? 'Later' : `${release.version} ${release.name}`}</Pill>}
          {t.security_critical && <SecurityFlag />}
          {t.open_dependencies > 0 && <Pill tone="warn">Waiting on {t.open_dependencies}</Pill>}
        </div>
      </header>
      <Flash searchParams={searchParams} />

      <div className="px-3 lg:px-6">
        <Bento>
          {t.needs_refinement && (
            <Cell span={{ md: 6, xl: 12 }} icon={PencilRuler} title="Draft from the spec" tone="accent">
              <div className="flex flex-wrap items-center gap-4">
                <p className="min-w-0 flex-1 text-[13px] leading-relaxed text-muted">This task was generated so {requirements.length} requirement{requirements.length === 1 ? '' : 's'} stay traced. It can&apos;t be started or recommended until it has acceptance criteria and a confirmed estimate. Split it if it&apos;s more than one job.</p>
                <Gate items={[
                  { label: 'Acceptance criteria', met: crit.length > 0 },
                  { label: 'Confirmed estimate', met: t.est_founder_minutes != null && !provisional },
                ]} />
                <form action={refineTask}><H /><Button kind="primary" disabled={!crit.length || t.est_founder_minutes == null || provisional}>Mark refined</Button></form>
              </div>
            </Cell>
          )}
          <Cell span={{ md: 6, xl: 8 }} icon={Target} title="Objective" action={<Edit>
            <form action={updateTask} className="grid gap-3"><H />
              <Field label="Title"><Input name="title" defaultValue={t.title} required maxLength={200} /></Field>
              <Field label="What this delivers"><Textarea name="description" rows={3} defaultValue={t.description ?? ''} /></Field>
              <Field label="Why it matters" hint="Who it helps and why it's worth building."><Textarea name="business_justification" rows={2} defaultValue={t.business_justification ?? ''} /></Field>
              <div className="grid gap-3 md:grid-cols-2">
                <Field label="Implementation requirements"><Textarea name="implementation_notes" rows={3} defaultValue={t.implementation_notes ?? ''} /></Field>
                <Field label="Security and data integrity"><Textarea name="security_notes" rows={3} defaultValue={t.security_notes ?? ''} /></Field>
              </div>
              <div><Button kind="primary">Save</Button></div>
            </form></Edit>}>
            <p className="text-[15px] leading-relaxed text-ink">{t.description || <span className="text-muted">No description yet.</span>}</p>
            <div className="mt-4 grid gap-3 md:grid-cols-3">
              <div className="well px-3.5 py-3"><div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Why it matters</div><p className="mt-1 text-[13px] text-muted">{t.business_justification || 'Not written yet.'}</p></div>
              <div className="well px-3.5 py-3"><div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">How to build it</div><p className="mt-1 text-[13px] text-muted">{t.implementation_notes || 'No implementation notes.'}</p></div>
              <div className="well px-3.5 py-3"><div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Security and integrity</div><p className="mt-1 text-[13px] text-muted">{t.security_notes || (t.security_critical ? 'Security-critical. Add the specific risks.' : 'No special considerations noted.')}</p></div>
            </div>
          </Cell>

          <Cell span={{ md: 6, xl: 4 }} icon={Gauge} title="Status and priority" action={<Edit>
            <form action={updateTask} className="grid grid-cols-2 gap-3"><H />
              <Field label="Priority"><Select name="priority" defaultValue={String(t.priority)}><option value="1">P1</option><option value="2">P2</option><option value="3">P3</option></Select></Field>
              <Field label="Business impact"><Select name="business_impact" defaultValue={String(t.business_impact)}>{[1, 2, 3, 4, 5].map(n => <option key={n}>{n}</option>)}</Select></Field>
              <Field label="Module"><Input name="module" defaultValue={t.module ?? ''} /></Field>
              <Field label="Release"><Select name="target_release_id" defaultValue={t.target_release_id ?? ''}><option value="">No release</option>{facets.releases.map(r => <option key={r.id} value={r.id}>{r.version === 'later' ? 'Later' : r.version}</option>)}</Select></Field>
              <input type="hidden" name="security_present" value="1" />
              <label className="col-span-2 flex items-center gap-2 text-[13px]"><input type="checkbox" name="security_critical" defaultChecked={t.security_critical} className="accent-[var(--accent)]" /> Security-critical</label>
              <div className="col-span-2"><Button kind="primary">Save</Button></div>
            </form></Edit>}>
            <ol className="flex items-center gap-1" aria-label="Progress">
              {FLOW.map((s, i) => (
                <li key={s} className="flex-1" title={STATUS_LABEL[s]}>
                  <div className={cx('h-1.5 rounded-full', i <= stepIdx ? '' : 'bg-surface-3')} style={i <= stepIdx ? { background: STATUS_COLOR[t.status] ?? 'var(--accent)' } : undefined} />
                </li>
              ))}
            </ol>
            <div className="mt-1.5 flex justify-between text-[11px] text-faint"><span>Backlog</span><span className="text-ink">{STATUS_LABEL[t.status]}</span><span>Released</span></div>
            <div className="mt-4 grid grid-cols-2 gap-2">
              <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Priority</div><div className="font-display text-xl font-semibold">P{t.priority}</div></div>
              <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Business impact</div><div className="mt-2"><Impact value={t.business_impact} /></div></div>
            </div>
            {!done && (
              <form action={setStatus} className="mt-3 flex flex-wrap gap-2"><H />
                <Select name="status" defaultValue={t.status} aria-label="Move to" className="w-auto min-w-36 flex-1">
                  {Object.entries(STATUS_LABEL).filter(([v]) => !['accepted', 'released'].includes(v)).map(([v, l]) => <option key={v} value={v}>{l}</option>)}
                </Select>
                <Input name="blocked_reason" placeholder="If blocked: why" defaultValue={t.blocked_reason ?? ''} aria-label="Blocked reason" className="min-w-36 flex-1" />
                <Button>Move</Button>
              </form>
            )}
            {t.status === 'blocked' && t.blocked_reason && <p className="mt-2 text-xs text-danger">Blocked: {t.blocked_reason}</p>}
          </Cell>

          <Cell span={{ md: 6, xl: 5 }} icon={ListChecks} title={`Acceptance criteria · ${metCount} of ${crit.length} met`} action={<Edit label="Add">
            <form action={addCriterion} className="grid gap-3"><H />
              <Field label="New criterion" hint="Something a person can check against evidence."><Textarea name="statement" rows={2} required /></Field>
              <div><Button kind="primary">Add criterion</Button></div>
            </form></Edit>}>
            {crit.length === 0 ? <p className="text-sm text-muted">No acceptance criteria yet. Add them before anyone builds this.</p> : (
              <ol className="space-y-2.5">{crit.map(c => (
                <li key={c.id} className="flex gap-3 text-[13px] leading-snug">
                  <span className={cx('mt-0.5 grid h-5 w-5 shrink-0 place-items-center rounded-full text-[10.5px] font-semibold tabular',
                    c.status === 'met' ? 'bg-ok text-accent-fg' : c.status === 'not_met' ? 'bg-danger text-accent-fg' : 'border border-line-strong text-muted')}>{c.status === 'met' ? '✓' : c.status === 'not_met' ? '✕' : c.position}</span>
                  <div className="min-w-0 flex-1">
                    <span className={c.status === 'met' ? 'text-muted' : 'text-ink'}>{c.statement}</span>
                    {c.status !== 'open' && <span className="block text-[11px] text-faint">{c.status === 'met' ? 'Met' : 'Not met'} · {c.decider ?? 'staff'}</span>}
                    {!done && c.status !== 'met' && (verifiedEvidence.length > 0 ? (
                      <form action={decideCriterion} className="mt-1.5 flex flex-wrap gap-1.5"><H /><input type="hidden" name="id" value={c.id} />
                        <Select name="evidence_id" aria-label={`Evidence for criterion ${c.position}`} className="h-8 min-w-0 flex-1 text-xs">
                          {verifiedEvidence.map(e => <option key={e.id} value={e.id}>{e.kind.replace('_', ' ')}: {e.summary.slice(0, 60)}</option>)}
                        </Select>
                        <Button name="status" value="met" className="h-8 text-xs">Met</Button>
                        <Button name="status" value="not_met" className="h-8 text-xs">Not met</Button>
                      </form>
                    ) : <span className="block text-[11px] text-faint">Verify evidence below to check this off.</span>)}
                  </div>
                </li>))}</ol>
            )}
          </Cell>

          <Cell span={{ md: 3, xl: 3 }} icon={Timer} title="Time" action={<Edit>
            <form action={updateTask} className="grid grid-cols-2 gap-2"><H />
              <Field label="You, est. (min)"><Input name="est_founder_minutes" inputMode="numeric" defaultValue={t.est_founder_minutes ?? ''} /></Field>
              <Field label="Engineering, est."><Input name="est_engineering_minutes" inputMode="numeric" defaultValue={t.est_engineering_minutes ?? ''} /></Field>
              <Field label="You, actual"><Input name="actual_founder_minutes" inputMode="numeric" defaultValue={t.actual_founder_minutes ?? ''} /></Field>
              <Field label="Engineering, actual"><Input name="actual_engineering_minutes" inputMode="numeric" defaultValue={t.actual_engineering_minutes ?? ''} /></Field>
              <div className="col-span-2"><Button kind="primary">Save</Button></div>
            </form></Edit>}>
            <TimeSplit founder={t.est_founder_minutes} engineering={t.est_engineering_minutes} provisional={provisional} />
            {(t.actual_founder_minutes != null || t.actual_engineering_minutes != null) && <p className="mt-2 text-xs text-muted">Actual: you {t.actual_founder_minutes ?? '—'}m · engineering {t.actual_engineering_minutes ?? '—'}m</p>}
            {provisional && <form action={confirmEstimate} className="mt-2"><H /><Button className="h-8 text-xs">Looks right, confirm</Button></form>}
          </Cell>

          <Cell span={{ md: 3, xl: 4 }} icon={BadgeCheck} title="Founder acceptance" tone={done ? undefined : verified > 0 && isFounder ? 'accent' : undefined}>
            <Gate items={[
              { label: 'At least one piece of verified evidence', met: verified > 0, hint: evidence.length ? `${evidence.length - verified} waiting for verification below` : 'Add and verify evidence below' },
              { label: 'Every acceptance criterion met', met: allMet || done, hint: `${crit.length - metCount} still open` },
              { label: 'Accepted by the founder', met: done, hint: isFounder ? undefined : 'Only the founder can accept' },
              { label: 'MFA-verified session', met: session.aal === 'aal2' || done, hint: 'Sign in again with MFA' },
            ]} />
            {done ? <p className="mt-3 text-[13px] text-ok">{STATUS_LABEL[t.status]}.</p>
              : isFounder && verified > 0 && allMet && session.aal === 'aal2' ? (
                <form action={acceptTask} className="mt-3 flex gap-2"><H />
                  <Input name="note" placeholder="Note (optional)" aria-label="Acceptance note" className="flex-1" />
                  <Button kind="primary">Accept</Button>
                </form>
              ) : null}
          </Cell>

          <Cell span={{ md: 6, xl: 8 }} icon={GitBranch} title="Dependencies" action={<Edit label="Change">
            <form action={addDependency} className="flex gap-2"><H /><Input name="depends_on" placeholder="Waits on task ID, e.g. S1-06" aria-label="Depends on" /><Button><Plus size={14} />Add</Button></form>
            {dependsOn.length > 0 && <ul className="mt-3 space-y-1">{dependsOn.map(dd => (
              <li key={dd.id} className="flex items-center gap-2 text-[13px]"><span className="font-mono text-xs text-muted">{dd.ref}</span><span className="flex-1 truncate">{dd.title}</span>
                <form action={removeDependency}><H /><input type="hidden" name="depends_on_id" value={dd.id} /><button className="text-xs text-faint hover:text-danger">Remove</button></form></li>))}</ul>}
          </Edit>}>
            <DependencyFlow
              before={dependsOn.map(x => ({ ...x, href: `${base}/tasks/${x.ref}` }))}
              self={{ ref: t.ref, title: t.title }}
              after={dependents.map(x => ({ ...x, href: `${base}/tasks/${x.ref}` }))} />
          </Cell>

          <Cell span={{ md: 6, xl: 4 }} icon={Rocket} title="Release" href={`${base}/releases`}>
            {release ? (
              <>
                <div className="font-display text-lg font-semibold">{release.version === 'later' ? 'Later' : `${release.version} ${release.name}`}</div>
                <div className="mt-1 text-[13px] text-muted">{release.status === 'released' ? 'Released' : 'Not released yet'}. Ships only after you verify the deployment yourself.</div>
              </>
            ) : <p className="text-[13px] text-muted">Not scheduled into a release yet.</p>}
          </Cell>

          <Cell span={{ md: 6, xl: 8 }} icon={FileSearch} title={`Evidence and verification · ${verified} of ${evidence.length} verified`} action={<Edit label="Add evidence">
            <form action={addEvidence} className="grid gap-2 md:grid-cols-[150px_1fr]"><H />
              <Select name="kind" aria-label="Kind">{EVIDENCE_KINDS.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</Select>
              <Input name="summary" placeholder="What it shows" required aria-label="Summary" />
              <Input name="url" placeholder="https://… (optional)" aria-label="Link" className="md:col-span-2" />
              <div><Button kind="primary">Add</Button></div>
            </form></Edit>}>
            {evidence.length === 0 ? <p className="text-sm text-muted">No evidence yet. Test output, screenshots, previews and pull requests go here. A task can&apos;t be accepted without at least one verified piece.</p> : (
              <ul className="space-y-2">{evidence.map(e => (
                <li key={e.id} className={cx('flex items-start gap-3 rounded-lg border px-3 py-2.5', e.verified_at ? 'border-ok/30 bg-ok-soft' : 'border-line bg-surface-2')}>
                  <span className="mt-1.5"><Dot color={e.verified_at ? 'var(--ok)' : e.submitted_via === 'agent_manual' ? 'var(--warn)' : 'var(--border-strong)'} /></span>
                  <div className="min-w-0 flex-1">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <Pill>{e.kind.replace('_', ' ')}</Pill>
                      {e.submitted_via === 'agent_manual' && <Pill tone="warn">Agent report</Pill>}
                      {e.verified_at ? <Pill tone="ok">Verified by {e.verifier ?? 'staff'}</Pill> : <Pill>Unverified</Pill>}
                    </div>
                    <p className="mt-1.5 whitespace-pre-wrap break-words text-[13px] leading-snug">{e.summary}</p>
                    {e.url && <a href={e.url} target="_blank" rel="noreferrer" className="mt-0.5 inline-flex items-center gap-1 text-xs text-accent">{e.url}<ExternalLink size={11} /></a>}
                    <div className="mt-0.5 text-[11px] text-faint">{e.submitter ?? 'Build session'} · {new Date(e.created_at).toLocaleString('en-US', { dateStyle: 'medium', timeStyle: 'short' })}</div>
                  </div>
                  {!e.verified_at && <form action={verifyEvidence}><H /><input type="hidden" name="id" value={e.id} /><Button className="h-8 text-xs" title="Confirm you checked this yourself">Verify</Button></form>}
                </li>))}</ul>
            )}
          </Cell>

          <div className="flex flex-col gap-3 md:col-span-6 xl:col-span-4">
            <Cell icon={Bot} title={`Assignments · ${assignments.length}`} href={`${here}/assign`}>
              {latest ? (
                <Link href={`${here}/assign?v=${latest.version}`} className="well flex items-center gap-3 px-3 py-2.5 hover:bg-surface-3">
                  <span className="font-display text-lg font-semibold">v{latest.version}</span>
                  <span className="min-w-0 flex-1 text-[13px]">{latest.agent}<span className="block text-[11px] text-faint">{latest.status.replace('_', ' ')}</span></span><ArrowRight size={14} className="text-muted" />
                </Link>
              ) : <p className="text-[13px] text-muted">No assignment yet.</p>}
              <ButtonLink href={`${here}/assign`} className="mt-3">Generate a new one</ButtonLink>
            </Cell>
            <Cell icon={Code2} title="Code" action={<Edit label="Add">
              <form action={addCodeRef} className="grid gap-2"><H />
                <Select name="kind" aria-label="Reference kind"><option value="branch">Branch</option><option value="commit">Commit</option><option value="pull_request">Pull request</option><option value="repository">Repository</option></Select>
                <Input name="value" placeholder="Name, hash or number" aria-label="Reference" />
                <Input name="url" placeholder="https://github.com/… (optional)" aria-label="Link" />
                <Button kind="primary">Add reference</Button>
              </form></Edit>}>
              {codeRefs.length === 0 ? <p className="text-[13px] text-muted">No branches, commits or pull requests linked.</p> : (
                <ul className="space-y-1.5">{codeRefs.map(c => (
                  <li key={c.id} className="flex items-center gap-2 text-[13px]"><Pill>{c.kind.replace('_', ' ')}</Pill>{c.url ? <a href={c.url} target="_blank" rel="noreferrer" className="truncate text-accent">{c.value}</a> : <span className="truncate font-mono text-xs">{c.value}</span>}</li>))}</ul>
              )}
            </Cell>
          </div>

          <Cell span={{ md: 6, xl: 8 }} icon={BookOpen} title={`Source requirements · ${requirements.length}`}>
            {requirements.length === 0 ? <p className="text-[13px] text-muted">Not linked to a spec line. Tasks added by hand should claim the requirements they deliver.</p> : (
              <details>
                <summary className="cursor-pointer text-[13px] text-muted hover:text-ink">Show {requirements.length} requirement{requirements.length > 1 ? 's' : ''} from {t.source_section}</summary>
                <ul className="mt-3 space-y-1.5">{requirements.map(r => (
                  <li key={r.ref} className="flex gap-3 text-[13px]"><span className="shrink-0 font-mono text-[11px] text-muted">{r.ref}</span><span className="min-w-0 flex-1">{r.title}</span>
                    <span className="shrink-0 text-[11px] text-faint">{r.source_doc.replace('docs/', '')}:{r.source_line}</span></li>))}</ul>
              </details>
            )}
          </Cell>

          <Cell span={{ md: 6, xl: 8 }} icon={Bug} title={`Defects · ${openDefects.length} open`} action={<Edit label="Report defect">
            <form action={reportDefect} className="grid gap-2 md:grid-cols-[1fr_140px]"><H />
              <Input name="title" placeholder="What's wrong, in one line" required aria-label="Defect title" />
              <Select name="severity" defaultValue="medium" aria-label="Severity"><option value="critical">Critical</option><option value="high">High</option><option value="medium">Medium</option><option value="low">Low</option></Select>
              <Textarea name="steps" rows={2} placeholder="Steps to reproduce" aria-label="Steps" className="md:col-span-2" />
              <Input name="expected" placeholder="Expected" aria-label="Expected" />
              <Input name="actual" placeholder="Actual" aria-label="Actual" />
              <div><Button kind="primary">Report</Button></div>
            </form></Edit>}>
            {defects.length === 0 ? <p className="text-[13px] text-muted">No defects reported against this task. An open critical defect blocks its release.</p> : (
              <ul className="space-y-2">{defects.map(d => (
                <li key={d.id} className="rounded-lg border border-line bg-surface-2 px-3 py-2.5">
                  <div className="flex flex-wrap items-center gap-1.5"><span className="font-mono text-xs text-muted">{d.ref}</span><Pill tone={SEVERITY_TONE[d.severity]}>{d.severity}</Pill><Pill tone={['resolved', 'wont_fix'].includes(d.status) ? 'ok' : undefined}>{d.status.replace('_', ' ')}</Pill></div>
                  <p className="mt-1 text-[13px]">{d.title}</p>
                  {(d.expected || d.actual) && <p className="mt-0.5 text-xs text-muted">Expected {d.expected ?? '—'} · got {d.actual ?? '—'}</p>}
                  {d.resolution && <p className="mt-0.5 text-xs text-ok">{d.resolution}</p>}
                  {['open', 'fixing'].includes(d.status) && (
                    <form action={updateDefect} className="mt-2 flex flex-wrap gap-1.5"><H /><input type="hidden" name="id" value={d.id} />
                      <Input name="resolution" placeholder="Resolution (needed to resolve)" aria-label="Resolution" className="h-8 min-w-40 flex-1 text-xs" />
                      {d.status === 'open' && <Button name="status" value="fixing" className="h-8 text-xs">Fixing</Button>}
                      <Button name="status" value="resolved" className="h-8 text-xs">Resolved</Button>
                    </form>
                  )}
                </li>))}</ul>
            )}
          </Cell>

          <Cell span={{ md: 6, xl: 4 }} icon={Scale} title="Governing standards" href="/studio/knowledge?category=architecture_standard">
            {standards.length ? <ul className="space-y-1.5">{standards.map(s => <li key={s.ref} className="text-[13px]"><span className="font-mono text-[11px] text-muted">{s.ref}</span> {s.title}</li>)}</ul>
              : <p className="text-[13px] text-muted">Every task follows the studio&apos;s governing standards (security, data isolation, design, process). They&apos;re included in assignments as approved knowledge, not tracked as tasks.</p>}
          </Cell>

          <Cell span={{ md: 6, xl: 4 }} icon={History} title="Approval history">
            {approvals.length === 0 ? <p className="text-[13px] text-muted">No approvals recorded.</p> : (
              <ul className="space-y-2">{approvals.map(a => (
                <li key={a.id} className="flex gap-2.5 text-[13px]"><span className="mt-1.5"><Dot color={a.decision === 'approved' ? 'var(--ok)' : 'var(--danger)'} /></span>
                  <span>{a.approver} {a.decision} · {a.kind.replace('_', ' ')}<span className="block text-[11px] text-faint">{a.authority} · {new Date(a.created_at).toLocaleString('en-US', { dateStyle: 'medium', timeStyle: 'short' })}</span>{a.note && <span className="block text-xs text-muted">{a.note}</span>}</span></li>))}</ul>
            )}
          </Cell>
        </Bento>
      </div>
    </>
  );
}
