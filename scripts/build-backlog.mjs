#!/usr/bin/env node
// Builds the Studio OS backlog from the master specification, the approved amendments and the release plans.
//
// Every bulleted, numbered or normative line in the sources becomes one of:
//   standard     a governing rule. Never a task; compiled into an approved "Governing standards" knowledge record.
//   requirement  a capability. Must be delivered by at least one task (coverage is checked below).
//   context      background (business model, planning notes). Kept and searchable, but not work.
//
// Requirements are grouped into epics (one per source section and release). Tasks are either
//   executable  hand-written in backlog/<release>-plan.json with estimates, dependencies and acceptance criteria, or
//   draft       generated for any requirement no executable task claims yet. Drafts need refinement before work starts,
//               so the gap stays visible instead of disappearing.
//
// Usage: node scripts/build-backlog.mjs   (writes backlog/backlog.json and docs/BACKLOG.md)

import { readFileSync, writeFileSync, mkdirSync, existsSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const sources = [
  { file: 'docs/MASTER_SPECIFICATION.md', prefix: 'SPEC' },
  { file: 'docs/AMENDMENTS.md', prefix: 'AMD' },
];
const PLANS = ['backlog/s1-plan.json', 'backlog/r1-plan.json'];

const RELEASES = {
  S1: { version: '0.1.0', name: 'S1 Self-hosting' }, R1: { version: '0.2.0', name: 'R1 Win' }, R2: { version: '0.3.0', name: 'R2 Sell' },
  R3: { version: '0.4.0', name: 'R3 Build' }, R4: { version: '1.0.0', name: 'R4 Keep' }, LATER: { version: 'later', name: 'Later' },
};
const ORDER = ['S1', 'R1', 'R2', 'R3', 'R4', 'LATER'];
const PLAN_RELEASE = { 'backlog/s1-plan.json': 'S1', 'backlog/r1-plan.json': 'R1' };

// Section key -> [module, release, default type]. Types: R requirement, S standard, C context.
const SECTION = {
  'SPEC-1': ['Business model', 'LATER', 'C'], 'SPEC-2': ['Principles', 'S1', 'S'], 'SPEC-3': ['Architecture', 'S1', 'S'],
  'SPEC-4': ['Architecture', 'S1', 'S'], 'SPEC-5': ['Shell and navigation', 'S1', 'R'], 'SPEC-6': ['Home and attention', 'R1', 'R'],
  'SPEC-7': ['Pipeline', 'R1', 'R'], 'SPEC-8': ['Clients', 'R1', 'R'], 'SPEC-9': ['Discovery', 'R1', 'R'], 'SPEC-10': ['Meetings', 'R1', 'R'],
  'SPEC-11': ['Data sources', 'R1', 'R'], 'SPEC-12': ['Requirements', 'R1', 'R'], 'SPEC-13': ['Commercial', 'R2', 'R'],
  'SPEC-14': ['Marketplace', 'R2', 'R'], 'SPEC-15': ['Lifecycle and gates', 'R3', 'R'], 'SPEC-16': ['Customer tracker', 'R3', 'R'],
  'SPEC-17': ['Creative approvals', 'R3', 'R'], 'SPEC-18': ['Build Studio', 'R3', 'R'], 'SPEC-19': ['Prompt engine', 'S1', 'R'],
  'SPEC-20': ['Quality assurance', 'R3', 'R'], 'SPEC-21': ['Sandbox and acceptance', 'R3', 'R'], 'SPEC-22': ['Agreements', 'R2', 'R'],
  'SPEC-23': ['Finance', 'R2', 'R'], 'SPEC-24': ['Delivery', 'R3', 'R'], 'SPEC-25': ['Warranty and maintenance', 'R4', 'R'],
  'SPEC-26': ['Blueprints', 'R4', 'R'], 'SPEC-27': ['Automation', 'R3', 'R'], 'SPEC-28': ['Customer portal', 'R1', 'R'],
  'SPEC-29': ['Design system', 'S1', 'S'], 'SPEC-30': ['Data architecture', 'S1', 'S'], 'SPEC-31': ['Roles and permissions', 'S1', 'R'],
  'SPEC-32': ['Process', 'S1', 'S'], 'SPEC-33': ['Release planning', 'LATER', 'C'], 'SPEC-34': ['Demo environment', 'R4', 'R'],
  'SPEC-35': ['Definition of done', 'S1', 'S'], 'SPEC-36': ['Process', 'S1', 'C'],
  'AMD-OW-001': ['Release planning', 'LATER', 'C'], 'AMD-OW-002': ['Marketplace', 'R2', 'R'], 'AMD-OW-003': ['Blueprints', 'R4', 'R'],
  'AMD-OW-004': ['Security', 'S1', 'S'], 'AMD-OW-005': ['Finance', 'R2', 'R'], 'AMD-OW-006': ['Design system', 'S1', 'S'],
  'AMD-OW-007': ['Commercial', 'R2', 'R'], 'AMD-OW-008': ['Architecture', 'S1', 'S'], 'AMD-FD-001': ['Decisions', 'S1', 'S'],
  'AMD-FA-001': ['Product Development', 'S1', 'R'], 'AMD-FA-002': ['Knowledge Core', 'S1', 'R'], 'AMD-FA-003': ['Intelligence', 'LATER', 'R'],
  'AMD-FA-004': ['Design system', 'S1', 'R'], 'AMD-FA-005': ['Product Development', 'S1', 'R'],
};

// Group-level overrides: "<section>|<group prefix>" -> { type?, release?, module? }.
const GROUP = [
  ['SPEC-2|Think of the following', { type: 'C' }],
  ['SPEC-9|Discovery intelligence', { release: 'LATER' }],
  ['SPEC-13|Include an internal customer value calculator', { release: 'LATER' }],
  ['SPEC-33|Future development may include', { type: 'R', module: 'Future integrations' }],
  ['AMD-FA-001|Master development backlog / Supplementary', { release: 'LATER', module: 'Supplementary' }],
  ['AMD-FA-001|Rules', { type: 'S' }],
  ['AMD-FA-002|AI integration architecture', { release: 'LATER' }],
  ['AMD-FA-002|Security', { type: 'S' }],
  ['AMD-FA-003|Architectural direction', { type: 'S' }],
  ['AMD-FA-003|Rules', { type: 'S' }],
  ['AMD-FA-004|Visual language', { type: 'S' }],
  ['AMD-FA-004|Rules', { type: 'C' }],
  ['AMD-FA-005|Mobile Command Center', { release: 'LATER', module: 'Mobile' }],
  ['AMD-FA-005|Direction', { type: 'C' }],
  ['AMD-FA-005|Rules', { type: 'C' }],
];

// Supplementary items with a home release other than Later.
const ITEM_RELEASE = [
  [/configurable studio branding|prompt revision history|engineering assignment management|github repository and branch|development evidence|revision-specific approval history|task dependencies and lifecycle gates/i, 'S1'],
  [/meeting scheduling, agendas|meeting requests|lead follow-up reminders|centralized action center|industry-specific questionnaire templates/i, 'R1'],
  [/hosting agreements and billing|discount authorization|proposal and invoice pdf|advanced payment milestone|recurring revenue projections|estimated versus actual labor|project profitability|business expense|customer roi|upsell/i, 'R2'],
  [/requirements-to-test traceability|defect management|time tracking|standard lifecycle automations|customer document libraries|notification center/i, 'R3'],
  [/maintenance renewal reminders|maintenance hour consumption|warranty and billable work|reusable blueprint creation|post-launch application dashboards/i, 'R4'],
];

// Individual lines in non-supplementary sections whose home release differs from their section's.
const SECTION_ITEM = [
  ['SPEC-6', /revenue|deposits|invoices|profitability/i, 'R2'],
  ['SPEC-6', /active customers|active development projects|pending approvals|upcoming delivery commitments/i, 'R3'],
  ['SPEC-6', /warranty expirations|maintenance renewals/i, 'R4'],
  ['SPEC-9', /^(construction|landscaping|restaurants|property management|professional services|small manufacturing)$/i, 'LATER'],
];

const SECURITY = /\b(secur|auth|mfa|multi-factor|permission|isolation|secret|credential|encrypt|audit|backup|recovery|row-level|rls|least-privilege|rate limit|session|signed url|upload validation|redact|privileged|access control|access-control)/i;
const NORMATIVE = /\b(must|should|shall|never|do not|don't|support|allow|create|build|include|establish|require|preserve|maintain|distinguish|ensure|provide|generate|track|notify|design|record|implement|prioritize|avoid)\b/i;
const PROHIBITION = /^(do not|don't|never|avoid)\b/i;

const hash = s => createHash('sha1').update(s).digest('hex').slice(0, 8);
const clean = s => s.replace(/\*\*/g, '').replace(/`/g, '').replace(/\s+/g, ' ').trim().replace(/[.:]$/, '');
const TYPE = { R: 'requirement', S: 'standard', C: 'context' };

// ---------- 1. Parse every line into a requirement record ----------

const requirements = [];
for (const { file, prefix } of sources) {
  const lines = readFileSync(join(root, file), 'utf8').split('\n');
  let section = null, title = null, sub = null, lead = null, n = 0;
  const add = (text, line, kind) => {
    if (!section) return;
    n += 1;
    const group = [sub, lead].filter(Boolean).join(' / ') || 'Rules';
    const [module0, release0, type0] = SECTION[section] ?? ['Unmapped', 'LATER', 'R'];
    let module = module0, release = release0, type = type0;
    for (const [key, o] of GROUP) {
      const [sk, frag] = key.split('|');
      if (sk === section && group.toLowerCase().startsWith(frag.toLowerCase())) { type = o.type ?? type; release = o.release ?? release; module = o.module ?? module; }
    }
    if (module === 'Supplementary') for (const [re, rel] of ITEM_RELEASE) if (re.test(text)) { release = rel; break; }
    for (const [sk, re, rel] of SECTION_ITEM) if (sk === section && re.test(clean(text))) { release = rel; break; }
    if (type === 'R' && kind === 'rule' && PROHIBITION.test(clean(text))) type = 'S';
    requirements.push({
      ref: `${section}.${String(n).padStart(3, '0')}`, source: file, line, section, sectionTitle: title, group, kind,
      text: clean(text), type: TYPE[type], module, release, securityCritical: SECURITY.test(text) || SECURITY.test(group),
    });
  };
  lines.forEach((raw, i) => {
    const line = raw.trim(); let m;
    if (prefix === 'SPEC' && (m = line.match(/^## (\d+)\. (.+)$/))) { section = `SPEC-${m[1]}`; title = clean(m[2]); sub = lead = null; n = 0; return; }
    if ((m = line.match(/^## (AMD-[A-Z]+-\d{3}) — (.+)$/))) { section = m[1]; title = clean(m[2]); sub = lead = null; n = 0; return; }
    if (!line || line === '---' || line.startsWith('# ')) return;
    if ((m = line.match(/^### (.+)$/))) { sub = clean(m[1]); lead = null; return; }
    if ((m = line.match(/^(?:- |\d+\. )(.+)$/))) { add(m[1], i + 1, 'item'); return; }
    if (!section) return;
    if (line.endsWith(':')) { lead = clean(line); return; }
    if (NORMATIVE.test(line)) { const saved = lead; lead = null; add(line, i + 1, 'rule'); lead = saved; }
  });
}
const byRef = new Map(requirements.map(r => [r.ref, r]));

// ---------- 2. Executable tasks from the release plans claim requirements ----------

function claims(selector) {
  const [section, groupPrefix, ...rest] = selector.split('|');
  const re = rest.length ? new RegExp(rest.join('|'), 'i') : null;
  return requirements.filter(r => r.section === section && r.type === 'requirement'
    && (groupPrefix === '*' || r.group.toLowerCase().startsWith(groupPrefix.toLowerCase()))
    && (!re || re.test(r.text)));
}

const tasks = [];
for (const planFile of PLANS) {
  if (!existsSync(join(root, planFile))) continue;
  const plan = JSON.parse(readFileSync(join(root, planFile), 'utf8'));
  const release = PLAN_RELEASE[planFile];
  for (const t of plan.tasks) {
    const refs = [...new Set((t.covers ?? []).flatMap(s => {
      const found = claims(s);
      if (!found.length) throw new Error(`${t.ref}: selector "${s}" matches no requirement`);
      return found.map(r => r.ref);
    }))];
    const primary = refs.length ? byRef.get(refs[0]).section : (t.sources ?? '').split(',')[0].trim() || null;
    tasks.push({
      id: t.ref, type: 'executable', title: t.title, module: t.module, release, epicSection: primary,
      requirementRefs: refs, description: t.description ?? null, acceptance: t.acceptance ?? [], deps: t.deps ?? [],
      estimateEngineeringMinutes: t.eng ?? null, estimateFounderMinutes: t.founder ?? null, status: t.status ?? 'backlog',
      blocked: t.blocked ?? null, securityCritical: !!t.security || refs.some(r => byRef.get(r).securityCritical),
      evidence: t.evidence ?? [], priority: 1,
    });
  }
}

// ---------- 3. Draft tasks for every requirement nothing claims yet ----------

const claimed = new Set(tasks.flatMap(t => t.requirementRefs));
const drafts = new Map();
const individual = r => r.module === 'Supplementary' || r.section === 'AMD-FA-003' || r.module === 'Mobile' || r.module === 'Future integrations';
function draftTitle(r) {
  if (individual(r)) return r.text;
  const g = r.group.split(' / ').pop();
  const label = g === 'Rules' ? 'core behaviour'
    : g.replace(/^(each|every) (.+?) (must have|should have|should include|must include|should display|should support|supports?)$/i, (_, __, noun) => `${noun} record`)
      .replace(/^(support|include|allow|create|establish|provide)\s+/i, '').replace(/\s+(including|such as)$/i, '')
      .replace(/^the customer should be able to /i, 'customer can ');
  return `${r.sectionTitle}: ${label.charAt(0).toLowerCase() + label.slice(1)}`;
}
for (const r of requirements) {
  if (r.type !== 'requirement' || claimed.has(r.ref)) continue;
  const key = individual(r) ? r.ref : `${r.section}|${r.group}|${r.release}`;
  if (!drafts.has(key)) drafts.set(key, { type: 'draft', title: draftTitle(r), module: r.module, release: r.release, epicSection: r.section, requirementRefs: [], acceptance: [], deps: [], status: 'backlog', priority: r.release === 'LATER' ? 3 : 2, securityCritical: false, evidence: [] });
  const d = drafts.get(key);
  d.requirementRefs.push(r.ref);
  d.securityCritical ||= r.securityCritical;
}
let dn = 0;
for (const d of drafts.values()) { dn += 1; d.id = `D-${String(dn).padStart(4, '0')}`; d.key = hash(d.requirementRefs.join(',')); tasks.push(d); }

// ---------- 4. Epics: one per source section and release ----------

const epics = new Map();
let en = 0;
const sectionTitle = s => requirements.find(r => r.section === s)?.sectionTitle ?? s;
for (const t of tasks) {
  const key = `${t.epicSection}|${t.release}`;
  if (!epics.has(key)) {
    en += 1;
    const sec = t.epicSection;
    epics.set(key, { ref: `EP-${String(en).padStart(3, '0')}`, title: `${sectionTitle(sec)}${t.release === 'LATER' ? ' (later)' : ''}`, module: SECTION[sec]?.[0] ?? t.module, section: sec, release: t.release, tasks: [] });
  }
  const e = epics.get(key);
  t.epic = e.ref; e.tasks.push(t.id);
}

// ---------- 5. Checks ----------

const coverage = new Map();
for (const t of tasks) for (const ref of t.requirementRefs) coverage.set(ref, (coverage.get(ref) ?? 0) + 1);
const uncovered = requirements.filter(r => r.type === 'requirement' && !coverage.has(r.ref));
const misfiled = tasks.flatMap(t => t.requirementRefs.filter(ref => byRef.get(ref).type !== 'requirement').map(ref => `${t.id}:${ref}`));
const badDeps = tasks.flatMap(t => t.deps.filter(d => !tasks.some(x => x.id === d)).map(d => `${t.id}->${d}`));
if (uncovered.length || misfiled.length || badDeps.length) {
  console.error('Backlog check failed', { uncovered: uncovered.map(r => r.ref), misfiled, badDeps });
  process.exit(1);
}

// ---------- 6. Output ----------

mkdirSync(join(root, 'backlog'), { recursive: true });
const generatedFrom = [...sources.map(s => s.file), ...PLANS].filter(f => existsSync(join(root, f)))
  .map(f => ({ file: f, sha1: createHash('sha1').update(readFileSync(join(root, f))).digest('hex') }));
writeFileSync(join(root, 'backlog/backlog.json'), JSON.stringify({ generatedFrom, releases: RELEASES, requirements, epics: [...epics.values()], tasks }, null, 2) + '\n');

const count = (type) => requirements.filter(r => r.type === type).length;
const exec = tasks.filter(t => t.type === 'executable'), draft = tasks.filter(t => t.type === 'draft');
let md = `# Studio OS Development Backlog\n\nGenerated by \`scripts/build-backlog.mjs\` from the master specification, the amendments and the release plans in \`backlog/\`. Don't edit by hand. In the running app, Studio OS is the record; this file is the import.\n\n`;
md += `| Kind | Count | What it is |\n| --- | --- | --- |\n`;
md += `| Requirements | ${count('requirement')} | Capabilities. Each is delivered by at least one task (checked) |\n`;
md += `| Standards | ${count('standard')} | Governing rules. Never tasks; compiled into the approved "Governing standards" knowledge record that every assignment can include |\n`;
md += `| Context | ${count('context')} | Background and planning notes. Kept, searchable, not work |\n`;
md += `| Epics | ${epics.size} | One per source section and release |\n`;
md += `| Executable tasks | ${exec.length} | Written in a release plan with estimates, dependencies and acceptance criteria |\n`;
md += `| Draft tasks | ${draft.length} | Requirements no executable task claims yet. Refined into executable tasks when their release starts |\n\n`;
md += `Checks passed: every requirement traced to a task; no standard or context line filed as a deliverable; every dependency points at a real task.\n\n`;
md += `| Release | Epics | Executable | Draft | Requirements |\n| --- | --- | --- | --- | --- |\n`;
for (const k of ORDER) {
  const ts = tasks.filter(t => t.release === k);
  md += `| ${RELEASES[k].name} | ${[...epics.values()].filter(e => e.release === k).length} | ${ts.filter(t => t.type === 'executable').length} | ${ts.filter(t => t.type === 'draft').length} | ${new Set(ts.flatMap(t => t.requirementRefs)).size} |\n`;
}
for (const k of ORDER) {
  const es = [...epics.values()].filter(e => e.release === k);
  if (!es.length) continue;
  md += `\n## ${RELEASES[k].name}\n`;
  for (const e of es) {
    md += `\n### ${e.ref} ${e.title}\n\n| Task | Kind | Requirements |\n| --- | --- | --- |\n`;
    for (const id of e.tasks) { const t = tasks.find(x => x.id === id); md += `| ${t.id} ${t.title} | ${t.type} | ${t.requirementRefs.length} |\n`; }
  }
}
writeFileSync(join(root, 'docs/BACKLOG.md'), md);
console.log(`requirements=${count('requirement')} standards=${count('standard')} context=${count('context')} epics=${epics.size} executable=${exec.length} drafts=${draft.length}`);
for (const k of ORDER) console.log(k, tasks.filter(t => t.release === k && t.type === 'executable').length, 'exec', tasks.filter(t => t.release === k && t.type === 'draft').length, 'draft');
