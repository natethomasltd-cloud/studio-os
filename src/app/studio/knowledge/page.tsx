import Link from 'next/link';
import { studioQuery } from '@/lib/ctx';
import { listKnowledge } from '@/lib/data';
import { PageHeader, Table, Th, Td, Badge, ButtonLink, Select, Input, Button, EmptyState } from '@/components/ui';
import { Flash } from '@/components/flash';
import { CATEGORIES, categoryLabel } from './categories';

type Props = { searchParams: Promise<Record<string, string | string[] | undefined>> };
export const metadata = { title: 'Knowledge Core' };

export default async function Knowledge({ searchParams }: Props) {
  const sp = await searchParams;
  const category = typeof sp.category === 'string' && sp.category ? sp.category : undefined;
  const search = typeof sp.q === 'string' && sp.q ? sp.q : undefined;
  const rows = await studioQuery((q) => listKnowledge(q, { category, q: search }));
  return (
    <>
      <PageHeader title="Knowledge Core" eyebrow="Knowledge" actions={<ButtonLink href="/studio/knowledge/new" kind="primary">New record</ButtonLink>}>
        The studio&apos;s authoritative context: decisions, standards, specs and agent instructions. Approved text is what agents receive. Drafts and AI-generated text stay drafts until you approve them.
      </PageHeader>
      <Flash searchParams={searchParams} />
      <div className="space-y-4 p-6 lg:p-8">
        <form className="flex flex-wrap gap-2" role="search">
          <Input name="q" placeholder="Search titles" defaultValue={search} className="w-56" aria-label="Search" />
          <Select name="category" defaultValue={category ?? ''} className="w-64" aria-label="Category">
            <option value="">All categories</option>{CATEGORIES.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
          </Select>
          <Button>Filter</Button>
        </form>
        {rows.length === 0 ? <EmptyState title="No knowledge records" action={<ButtonLink href="/studio/knowledge/new">Add the first one</ButtonLink>}>Start with the things you find yourself re-explaining to agents: architecture standards, brand rules, how you price.</EmptyState> : (
          <div className="rounded-lg border border-line bg-surface">
            <Table>
              <thead><tr><Th>Record</Th><Th>Category</Th><Th>Scope</Th><Th>Current</Th><Th>Sensitivity</Th></tr></thead>
              <tbody>{rows.map(r => (
                <tr key={r.id} className="hover:bg-surface-2">
                  <Td><Link href={`/studio/knowledge/${r.id}`} className="font-medium hover:text-accent">{r.title}</Link>{r.source && <div className="text-xs text-muted">{r.source}</div>}</Td>
                  <Td className="text-xs text-muted">{categoryLabel(r.category)}</Td>
                  <Td className="text-xs text-muted">{r.workspace_key ?? 'Studio-wide'}</Td>
                  <Td className="whitespace-nowrap">{r.revision ? <Badge tone="ok">Approved rev {r.revision}</Badge> : <Badge tone="warn">No approved text</Badge>} {r.has_draft && <Badge tone="info">Draft waiting</Badge>}</Td>
                  <Td><Badge tone={r.sensitivity === 'restricted' ? 'danger' : r.sensitivity === 'confidential' ? 'warn' : 'neutral'}>{r.sensitivity}</Badge></Td>
                </tr>))}</tbody>
            </Table>
          </div>
        )}
      </div>
    </>
  );
}
