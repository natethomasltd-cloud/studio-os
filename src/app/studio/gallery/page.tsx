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
      <div className="space-y-6 p-6 lg:p-8">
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
