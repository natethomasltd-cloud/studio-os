// End-to-end walkthrough against a running dev server, using the system Chrome.
// Usage: node tests/e2e/walkthrough.mjs [baseUrl] [screenshotDir]
import { chromium } from 'playwright-core';
import assert from 'node:assert/strict';
import { mkdirSync } from 'node:fs';

const base = process.argv[2] ?? 'http://localhost:3100';
const shots = process.argv[3] ?? '/tmp/sos-shots';
mkdirSync(shots, { recursive: true });
const browser = await chromium.launch({ executablePath: '/usr/bin/google-chrome', args: ['--no-sandbox'] });
const results = [];
const step = async (name, fn) => { try { await fn(); results.push(['PASS', name]); } catch (e) { results.push(['FAIL', name, e.message.split('\n')[0]]); } };

async function signIn(page, label, mfa) {
  await page.goto(`${base}/sign-in`);
  await page.getByText(label, { exact: true }).click();
  if (mfa) await page.getByLabel(/MFA-verified/).check();
  await page.getByRole('button', { name: 'Sign in' }).click();
  await page.waitForLoadState('networkidle');
}

const ctx = await browser.newContext({ viewport: { width: 1440, height: 900 }, colorScheme: 'light' });
const page = await ctx.newPage();

await step('founder signs in with MFA and lands on Home', async () => {
  await signIn(page, 'Founder', true);
  await page.getByRole('heading', { name: /Morning brief/ }).waitFor();
  await page.screenshot({ path: `${shots}/01-home.png`, fullPage: true });
});

await step('backlog lists the full backlog with filters', async () => {
  await page.goto(`${base}/studio/products/SOS?status=`);
  const rows = await page.locator('tbody tr').count();
  assert.ok(rows >= 200, `rows=${rows}`);
  await page.screenshot({ path: `${shots}/02-backlog.png` });
  await page.goto(`${base}/studio/products/SOS?release=0.1.0&status=`);
  assert.equal(await page.locator('tbody tr').count(), 19 + (await page.locator('tbody tr:has-text("DEV-")').count()));
});

await step('Available Time recommends work that fits and skips blocked work', async () => {
  await page.goto(`${base}/studio/products/SOS/available-time?m=30`);
  await page.getByText('Best fit').waitFor();
  const text = await page.locator('main').innerText();
  assert.ok(!/S1-17[\s\S]{0,80}Generate assignment/.test(text), 'blocked task offered');
  await page.screenshot({ path: `${shots}/03-available-time.png`, fullPage: true });
});

await step('task detail: evidence, verification and founder acceptance', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-01`);
  await page.getByLabel('Summary').fill('Spec committed verbatim; backlog generator coverage check passed (1,421 requirements, 201 tasks).');
  await page.getByLabel('Link').first().fill('https://github.com/natethomasltd-cloud/studio-os');
  await page.getByRole('button', { name: 'Add', exact: true }).first().click();
  await page.getByText('Evidence added').waitFor();
  await page.getByRole('button', { name: 'Verify' }).first().click();
  await page.getByText('Evidence verified').waitFor();
  await page.screenshot({ path: `${shots}/04-task-detail.png`, fullPage: true });
  await page.getByRole('button', { name: 'Accept task' }).click();
  await page.getByText('Accepted', { exact: true }).first().waitFor();
});

await step('a status rule violation shows in plain words', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-05`);
  await page.getByLabel('Status', { exact: true }).selectOption('deferred');
  await page.getByRole('button', { name: 'Update status' }).click();
  await page.getByText('Security-critical tasks cannot be deferred').waitFor();
});

await step('generate an assignment with chosen context, then paste a result', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-12/assign`);
  await page.getByText('Decision log').click();
  await page.getByRole('button', { name: /Generate assignment v1/ }).click();
  await page.getByText('Assignment generated and saved').waitFor();
  const body = await page.locator('pre').innerText();
  assert.match(body, /S1-12/); assert.match(body, /Acceptance criteria/);
  await page.screenshot({ path: `${shots}/05-assignment.png`, fullPage: true });
  await page.getByLabel('Agent result').fill('Built the Available Time page. Tests: 23 passing.');
  await page.getByRole('button', { name: 'Save result' }).click();
  await page.getByText('Result saved as unverified evidence').waitFor();
  await page.goto(`${base}/studio/products/SOS/tasks/S1-12`);
  await page.getByText('Built the Available Time page. Tests: 23 passing.').waitFor();
});

await step('secrets are refused in knowledge', async () => {
  await page.goto(`${base}/studio/knowledge/new`);
  await page.getByLabel('Title').fill('Leaky note');
  await page.getByLabel('Content (Markdown)').fill('Use api_key = sk-ant-abcdefghijklmnopqrstuvwx for testing');
  await page.getByRole('button', { name: 'Create record' }).click();
  await page.getByText(/can't hold|can’t hold/).waitFor();
});

await step('knowledge record: create draft, approve, see history', async () => {
  await page.goto(`${base}/studio/knowledge/new`);
  await page.getByLabel('Title').fill('Engineering standard: migrations');
  await page.getByLabel('Category').selectOption('architecture_standard');
  await page.getByLabel('Content (Markdown)').fill('Never edit an applied migration. Add a new numbered file.');
  await page.getByRole('button', { name: 'Create record' }).click();
  await page.getByText('Record created').waitFor();
  await page.getByRole('button', { name: /Approve revision 1/ }).click();
  await page.getByText(/Revision approved/).waitFor();
  await page.screenshot({ path: `${shots}/06-knowledge.png`, fullPage: true });
});

await step('branding is configuration', async () => {
  await page.goto(`${base}/studio/settings`);
  await page.getByLabel('Studio name').fill('Thomas Studio (working name)');
  await page.getByRole('button', { name: 'Save branding' }).click();
  await page.getByText('Branding saved').waitFor();
  assert.match(await page.locator('aside').innerText(), /Thomas Studio \(working name\)/);
  await page.getByLabel('Studio name').fill('Studio OS (dev)');
  await page.getByRole('button', { name: 'Save branding' }).click();
});

await step('gallery renders in light and dark', async () => {
  await page.goto(`${base}/studio/gallery`);
  await page.screenshot({ path: `${shots}/07-gallery-light.png`, fullPage: true });
  const dark = await browser.newContext({ viewport: { width: 1440, height: 900 }, colorScheme: 'dark', storageState: await ctx.storageState() });
  const p = await dark.newPage();
  await p.goto(`${base}/studio/gallery`); await p.screenshot({ path: `${shots}/08-gallery-dark.png`, fullPage: true });
  await p.goto(`${base}/studio/products/SOS/tasks/S1-12`); await p.screenshot({ path: `${shots}/09-task-dark.png` });
  await dark.close();
});

await step('phone layout works', async () => {
  const phone = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, storageState: await ctx.storageState() });
  const p = await phone.newPage();
  await p.goto(`${base}/studio/products/SOS/available-time?m=60`); await p.screenshot({ path: `${shots}/10-phone-available-time.png`, fullPage: true });
  await phone.close();
});

await step('a contractor cannot open the internal product', async () => {
  const c = await browser.newContext(); const p = await c.newPage();
  await signIn(p, 'Contractor', false);
  const res = await p.goto(`${base}/studio/products/SOS`);
  assert.equal(res.status(), 404);
  await c.close();
});

await step('a customer is kept out of the Command Center', async () => {
  const c = await browser.newContext(); const p = await c.newPage();
  await signIn(p, 'Ridgeline owner (customer)', false);
  await p.goto(`${base}/studio`);
  assert.match(p.url(), /\/portal$/);
  await c.close();
});

await browser.close();
for (const r of results) console.log(r.join(' | '));
if (results.some(r => r[0] === 'FAIL')) process.exit(1);
