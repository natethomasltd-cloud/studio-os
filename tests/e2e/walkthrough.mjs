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

async function expectCount(locator, n, ms = 20000) {
  const end = Date.now() + ms;
  while (Date.now() < end) { if ((await locator.count()) === n) return; await new Promise(r => setTimeout(r, 200)); }
  throw new Error(`expected ${n}, still ${await locator.count()}`);
}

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
  await page.getByRole('heading', { name: /Good to see you/ }).waitFor();
  await page.getByText('Action center').waitFor();
  await page.screenshot({ path: `${shots}/01-home.png`, fullPage: true });
});

await step('backlog lists the full backlog with filters', async () => {
  await page.goto(`${base}/studio/products/SOS?view=list&status=`);
  const rows = await page.locator('tbody tr').count();
  assert.ok(rows >= 140, `rows=${rows}`);
  await page.goto(`${base}/studio/products/SOS?view=list&status=&kind=draft&release=0.1.0`);
  assert.equal(await page.locator('tbody tr').count(), 0, 'S1 has no drafts: every S1 task is executable');
  await page.goto(`${base}/studio/products/SOS`);
  await page.getByText('Requirements coverage').waitFor();
  await page.screenshot({ path: `${shots}/02-product-overview.png`, fullPage: true });
  await page.goto(`${base}/studio/products/SOS?view=board&release=0.1.0`);
  assert.ok((await page.locator('section[aria-label] a.cell').count()) >= 19, 'S1 board shows its tasks');
  await page.screenshot({ path: `${shots}/02b-board.png` });
});

await step('Available Time recommends work that fits and skips blocked work', async () => {
  await page.goto(`${base}/studio/products/SOS/available-time?m=30`);
  await page.getByText('Recommended next action').waitFor();
  const hero = await page.locator('[data-cell], section.cell').filter({ hasText: 'Recommended next action' }).first().innerText();
  assert.ok(!/S1-17/.test(hero), 'blocked task offered');
  const propose = page.getByRole('button', { name: 'Propose provisional estimates' });
  if (await propose.count()) {
    await propose.click();
    await page.getByText(/Proposed provisional estimates for \d+ tasks|Every eligible task already has an estimate/).waitFor();
    assert.match(page.url(), /m=30/, 'keeps the chosen time');
  }
  await page.screenshot({ path: `${shots}/03-available-time.png`, fullPage: true });
});

await step('task detail: evidence, verification, criteria and founder acceptance', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-01`);
  await page.getByText('Add evidence').click();
  await page.getByLabel('Summary').fill('Spec committed verbatim; backlog generator traces every requirement to a task.');
  await page.getByLabel('Link').first().fill('https://github.com/natethomasltd-cloud/studio-os');
  await page.locator('form:has([aria-label="Summary"])').getByRole('button', { name: 'Add', exact: true }).click();
  await page.getByText('Evidence added').waitFor();
  await page.getByRole('button', { name: 'Verify' }).first().click();
  await page.getByText('Evidence verified').waitFor();
  assert.equal(await page.getByRole('button', { name: 'Accept', exact: true }).count(), 0, 'accept hidden while criteria are open');
  const met = page.getByRole('button', { name: 'Met', exact: true });
  for (let left = await met.count(); left > 0; left--) {
    await met.first().click();
    await expectCount(met, left - 1);
  }
  await page.screenshot({ path: `${shots}/04-task-detail.png`, fullPage: true });
  await page.getByRole('button', { name: 'Accept', exact: true }).click();
  await page.getByText('Accepted', { exact: true }).first().waitFor();
  await page.goto(`${base}/studio`);
  await page.getByText(/moved S1-01 to Accepted/).first().waitFor();
});

await step('a status rule violation shows in plain words', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-05`);
  await page.getByLabel('Move to').selectOption('deferred');
  await page.getByRole('button', { name: 'Move', exact: true }).click();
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

await step('report a defect against a task, then resolve it', async () => {
  await page.goto(`${base}/studio/products/SOS/tasks/S1-12`);
  await page.getByText('Report defect').click();
  await page.getByLabel('Defect title').fill('Recommendation list ignores a 15-minute window');
  await page.getByLabel('Expected', { exact: true }).fill('Short tasks offered');
  await page.getByLabel('Actual', { exact: true }).fill('Empty list');
  await page.getByRole('button', { name: 'Report', exact: true }).click();
  await page.getByText(/DEF-\d{3} reported/).waitFor();
  await page.getByRole('button', { name: 'Resolved', exact: true }).click();
  await page.getByText(/needs a resolution/).waitFor();
  await page.getByLabel('Resolution').fill('Duplicate of a seed estimate gap; fixed by confirming estimates');
  await page.getByRole('button', { name: 'Resolved', exact: true }).click();
  await page.getByText('Defect resolved').waitFor();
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
  await page.goto(`${base}/studio/knowledge`);
  await page.getByText('What the studio knows.').waitFor();
  await page.screenshot({ path: `${shots}/06b-knowledge-library.png`, fullPage: true });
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
  await p.goto(`${base}/studio`); await p.screenshot({ path: `${shots}/11-phone-command-center.png`, fullPage: true });
  await p.goto(`${base}/studio/products/SOS/tasks/S1-12`); await p.screenshot({ path: `${shots}/12-phone-task.png`, fullPage: true });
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
