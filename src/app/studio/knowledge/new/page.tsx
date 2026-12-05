import { PageHeader, Panel, Field, Input, Textarea, Select, Button } from '@/components/ui';
import { Flash } from '@/components/flash';
import { studioCtx } from '@/lib/ctx';
import { createKnowledge } from '../../actions';
import { CATEGORIES } from '../categories';

export const metadata = { title: 'New knowledge record' };

export default async function NewKnowledge({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  const { me } = await studioCtx();
  const canApprove = me.role === 'founder' || me.role === 'studio_admin';
  return (
    <>
      <PageHeader title="New knowledge record" eyebrow="Knowledge Core">Never paste passwords, keys or customer data here. Secrets are rejected automatically.</PageHeader>
      <Flash searchParams={searchParams} />
      <div className="max-w-3xl p-6 lg:p-8">
        <Panel>
          <form action={createKnowledge} className="grid gap-3 md:grid-cols-2">
            <input type="hidden" name="back" value="/studio/knowledge/new" />
            <div className="md:col-span-2"><Field label="Title"><Input name="title" required maxLength={200} /></Field></div>
            <Field label="Category"><Select name="category">{CATEGORIES.map(([v, l]) => <option key={v} value={v}>{l}</option>)}</Select></Field>
            <Field label="Scope"><Select name="scope"><option value="SOS">Studio OS product</option><option value="studio">Studio-wide</option></Select></Field>
            <Field label="Sensitivity" hint="Restricted: founder and admin only, and left out of assignments unless you tick it.">
              <Select name="sensitivity" defaultValue="internal"><option value="internal">Internal</option><option value="confidential">Confidential</option><option value="restricted">Restricted</option></Select>
            </Field>
            <Field label="Where it came from"><Select name="origin"><option value="founder">Written by me</option><option value="staff">Written by staff</option><option value="ai_generated">AI-generated</option><option value="imported">Imported document</option></Select></Field>
            <div className="md:col-span-2"><Field label="Source" hint="A file path, link or conversation it came from."><Input name="source" /></Field></div>
            <div className="md:col-span-2"><Field label="Content (Markdown)"><Textarea name="body" rows={14} required className="font-mono text-[13px]" /></Field></div>
            {canApprove && <label className="flex items-center gap-2 text-sm md:col-span-2"><input type="checkbox" name="approve" className="accent-[var(--accent)]" /> Approve now (otherwise it&apos;s saved as a draft)</label>}
            <div><Button kind="primary">Create record</Button></div>
          </form>
        </Panel>
      </div>
    </>
  );
}
