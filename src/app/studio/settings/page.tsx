import { studioCtx } from '@/lib/ctx';
import { PageHeader, Panel, Field, Input, Button, Notice } from '@/components/ui';
import { Flash } from '@/components/flash';
import { updateBranding } from '../actions';

export const metadata = { title: 'Settings' };

export default async function Settings({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  const { me, branding: b } = await studioCtx();
  const canEdit = me.role === 'founder' || me.role === 'studio_admin';
  return (
    <>
      <PageHeader title="Studio branding" eyebrow="Settings">The studio&apos;s name and identity are settings, not code. Change them any time; nothing needs a rebuild.</PageHeader>
      <Flash searchParams={searchParams} />
      <div className="max-w-2xl space-y-4 p-6 lg:p-8">
        {!canEdit && <Notice tone="info">Only the founder or an admin can change branding.</Notice>}
        <Panel>
          <form action={updateBranding} className="grid gap-3 md:grid-cols-2">
            <input type="hidden" name="back" value="/studio/settings" />
            <Field label="Studio name"><Input name="studio_name" defaultValue={b.studio_name} required disabled={!canEdit} /></Field>
            <Field label="Client portal name"><Input name="portal_name" defaultValue={b.portal_name} disabled={!canEdit} /></Field>
            <div className="md:col-span-2"><Field label="Logo address" hint="An https link to a square image. File upload arrives with storage setup."><Input name="logo_url" defaultValue={b.logo_url ?? ''} placeholder="https://" disabled={!canEdit} /></Field></div>
            <Field label="Email sender name"><Input name="email_from_name" defaultValue={b.email_from_name ?? ''} disabled={!canEdit} /></Field>
            <Field label="Email sender address"><Input name="email_from_address" type="email" defaultValue={b.email_from_address ?? ''} disabled={!canEdit} /></Field>
            <Field label="Email domain" hint="Used once the sending domain is verified."><Input name="email_domain" defaultValue={b.email_domain ?? ''} disabled={!canEdit} /></Field>
            {canEdit && <div className="md:col-span-2"><Button kind="primary">Save branding</Button></div>}
          </form>
        </Panel>
      </div>
    </>
  );
}
