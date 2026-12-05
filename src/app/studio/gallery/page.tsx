import { Rocket, Sparkles, ListChecks, GitBranch, Clock3, FileCheck2, Eye } from 'lucide-react';
import { Bento, Cell, Metric, Ring, Legend, Bar, StackedBar, ReleaseTrack, DependencyFlow, ActionQueue, ActivityFeed, Gate, Impact, TimeSplit, Pill } from '@/components/cells';
import { TimeTiles } from '@/components/time-tiles';
import { PageHeader, Panel, Button, Badge, StatusBadge, Notice, Field, Input, Select, Textarea, EmptyState, Table, Th, Td, PriorityMark, Minutes, STATUS_LABEL } from '@/components/ui';

export const metadata = { title: 'Component gallery' };

const swatches = [
  ['bg', 'Background'], ['surface', 'Surface'], ['surface-2', 'Surface 2'], ['surface-3', 'Surface 3'], ['border-strong', 'Border'],
  ['text', 'Text'], ['text-muted', 'Muted'], ['accent', 'Accent'], ['ok', 'OK'], ['warn', 'Warning'], ['danger', 'Danger'], ['info', 'Info'],
];

export default function Gallery() {
  return (
    <>
      <PageHeader title="Component gallery" eyebrow="Design system">
        Every building block in one place. Check it in light and dark mode (your system setting) and on your phone. This page is what you approve for S1-07.
      </PageHeader>
      <div className="space-y-6 px-3 py-2 lg:px-6">
        <p className="px-1 text-xs text-faint">Cells below use example values so every state is visible. Dashboards use only real data.</p>
        <Bento>
          <Cell span={{ md: 2, xl: 3 }} icon={Rocket} title="Metric cell"><Metric value="17" label="Waiting on your review" sub="Review and testing" /></Cell>
          <Cell span={{ md: 4, xl: 5 }} icon={Sparkles} title="Ring and legend">
            <div className="flex items-center gap-5"><Ring size={110} stroke={10} label="Example distribution" segments={[{ label: 'Accepted', value: 4, color: 'var(--ok)' }, { label: 'Review', value: 9, color: 'var(--warn)' }, { label: 'Not started', value: 6, color: 'var(--surface-3)' }]} center={<span className="font-display text-xl font-semibold">9</span>} />
              <div className="flex-1"><Legend total={19} segments={[{ label: 'Accepted', value: 4, color: 'var(--ok)' }, { label: 'Review', value: 9, color: 'var(--warn)' }, { label: 'Not started', value: 6, color: 'var(--surface-3)' }]} /></div></div>
          </Cell>
          <Cell span={{ md: 6, xl: 4 }} icon={Clock3} title="Time tiles"><TimeTiles base="/studio/products/SOS/available-time" compact selected={30} /><div className="mt-3"><TimeSplit founder={15} engineering={120} provisional /></div></Cell>
          <Cell span={{ md: 6, xl: 7 }} icon={Rocket} title="Release track"><ReleaseTrack current="S1" stops={[{ key: 'S1', label: 'Self-hosting', sub: '', done: 6, total: 19, status: 'planned' }, { key: 'R1', label: 'Win', sub: '30 tasks', done: 0, total: 0, status: 'planned' }, { key: 'R2', label: 'Sell', sub: '25 tasks', done: 0, total: 0, status: 'planned' }, { key: 'R3', label: 'Build', sub: '', done: 0, total: 0, status: 'planned' }, { key: 'R4', label: 'Keep', sub: '', done: 0, total: 0, status: 'planned' }]} /></Cell>
          <Cell span={{ md: 6, xl: 5 }} icon={ListChecks} title="Gate and impact"><Gate items={[{ label: 'Verified evidence', met: true }, { label: 'Founder acceptance', met: false, hint: 'Only the founder can accept' }]} /><div className="mt-3 flex items-center gap-3 text-xs text-muted">Business impact <Impact value={4} /></div><div className="mt-3 space-y-2"><Bar value={6} max={19} tone="ok" label="Example" /><StackedBar label="Example" segments={[{ label: 'a', value: 4, color: 'var(--ok)' }, { label: 'b', value: 9, color: 'var(--warn)' }, { label: 'c', value: 6, color: 'var(--surface-3)' }]} /></div></Cell>
          <Cell span={{ md: 6, xl: 7 }} icon={GitBranch} title="Dependency flow"><DependencyFlow before={[{ ref: 'S1-11', title: 'Task detail', status: 'review', href: '#' }]} self={{ ref: 'S1-12', title: 'Available Time' }} after={[{ ref: 'S1-19', title: 'Founder walkthrough', status: 'backlog', href: '#' }]} /></Cell>
          <Cell span={{ md: 3, xl: 5 }} icon={FileCheck2} title="Action queue"><ActionQueue empty="Nothing waiting." items={[{ key: 'a', icon: Eye, title: 'S1-10 Backlog view', meta: '1 report to verify, then accept', href: '#', cta: 'Review', tone: 'warn' }]} /></Cell>
          <Cell span={{ md: 3, xl: 12 }} title="Pills and feed"><div className="flex flex-wrap gap-1.5"><Pill tone="accent">Top priority</Pill><Pill tone="warn">Provisional</Pill><Pill tone="ok">Verified</Pill><Pill tone="danger">Security-critical</Pill><Pill tone="info">Draft waiting</Pill><Pill>Manual</Pill></div>
            <div className="mt-4"><ActivityFeed items={[{ key: '1', when: '2 min ago', text: 'Founder moved S1-01 to Accepted', tone: 'var(--ok)' }, { key: '2', when: '5 min ago', text: 'Agent result added to S1-12', tone: 'var(--info)' }]} /></div></Cell>
        </Bento>
        <Panel title="Type">
          <div className="space-y-2">
            <div className="text-2xl font-semibold tracking-tight">Page metric · 2xl semibold</div>
            <div className="text-xl font-semibold tracking-tight">Page title · xl semibold</div>
            <div className="text-[13px] font-semibold">Panel title · 13 semibold</div>
            <div className="text-sm">Body text · 14 regular. Plain words, short sentences, no corporate filler.</div>
            <div className="text-xs text-muted">Secondary text · 12 muted</div>
            <div className="font-mono text-xs">S1-12 · monospace for IDs and hashes</div>
          </div>
        </Panel>
        <Panel title="Color tokens">
          <div className="grid grid-cols-3 gap-3 sm:grid-cols-6">
            {swatches.map(([v, l]) => (
              <div key={v}><div className="h-12 rounded-md border border-line" style={{ background: `var(--${v})` }} /><div className="mt-1 text-xs">{l}</div><div className="font-mono text-[10px] text-faint">--{v}</div></div>
            ))}
          </div>
        </Panel>
        <Panel title="Buttons and status">
          <div className="flex flex-wrap gap-2"><Button kind="primary">Primary action</Button><Button>Secondary</Button><Button kind="ghost">Ghost</Button><Button kind="danger">Destructive</Button><Button kind="primary" disabled>Disabled</Button></div>
          <div className="mt-4 flex flex-wrap gap-2">{Object.keys(STATUS_LABEL).map(s => <StatusBadge key={s} status={s} />)}</div>
          <div className="mt-3 flex flex-wrap gap-2"><Badge tone="danger">Security</Badge><Badge tone="warn">Agent report</Badge><Badge tone="ok">Verified</Badge><Badge tone="accent">Best fit</Badge><Badge>Neutral</Badge></div>
        </Panel>
        <Panel title="Notices">
          <div className="space-y-2"><Notice tone="info">Information that helps, with the next step.</Notice><Notice tone="ok">Saved.</Notice><Notice tone="warn">Something to check before going on.</Notice><Notice tone="danger">Task S1-11 needs verified evidence before it can be accepted.</Notice></div>
        </Panel>
        <Panel title="Forms">
          <div className="grid gap-3 md:grid-cols-3">
            <Field label="Text" hint="Hints sit under the field."><Input placeholder="Placeholder" /></Field>
            <Field label="Select"><Select><option>P1</option><option>P2</option></Select></Field>
            <Field label="Disabled"><Input disabled defaultValue="Read-only value" /></Field>
            <div className="md:col-span-3"><Field label="Long text"><Textarea rows={3} /></Field></div>
          </div>
        </Panel>
        <Panel title="Table" padded={false}>
          <Table>
            <thead><tr><Th>ID</Th><Th>Task</Th><Th>Status</Th><Th className="text-right">Your time</Th></tr></thead>
            <tbody>
              <tr><Td className="font-mono text-xs"><PriorityMark p={1} /> S1-12</Td><Td>Available Time</Td><Td><StatusBadge status="review" /></Td><Td className="text-right"><Minutes m={15} /></Td></tr>
              <tr><Td className="font-mono text-xs"><PriorityMark p={2} /> DEV-0044</Td><Td>Proposal Studio: rules</Td><Td><StatusBadge status="backlog" /></Td><Td className="text-right"><Minutes m={null} /></Td></tr>
            </tbody>
          </Table>
        </Panel>
        <Panel title="Empty state"><EmptyState title="No evidence yet" action={<Button>Add evidence</Button>}>Every empty screen says what goes here and offers the first action.</EmptyState></Panel>
      </div>
    </>
  );
}
