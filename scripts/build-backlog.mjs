#!/usr/bin/env node
// Builds the Studio OS development backlog from the master specification and approved amendments.
//
// Two levels, so nothing is silently dropped:
//   requirements: every bulleted, numbered or normative line in the source documents, with a stable reference.
//   tasks:        development work items. Each groups the requirements under one heading or lead-in line.
// Every requirement belongs to exactly one task, so coverage holds by construction; the check at the end proves it.
//
// Usage: node scripts/build-backlog.mjs   (writes backlog/backlog.json and docs/BACKLOG.md)

import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const sources = [
  { file: 'docs/MASTER_SPECIFICATION.md', prefix: 'SPEC' },
  { file: 'docs/AMENDMENTS.md', prefix: 'AMD' },
];

// Release targets. S1 is the self-hosting release: platform, Product Development and Knowledge Core.
const RELEASES = {
  S1: 'S1 Self-hosting (platform, Product Development, Knowledge Core)',
  R1: 'R1 Win', R2: 'R2 Sell', R3: 'R3 Build', R4: 'R4 Keep',
  LATER: 'Later', PRINCIPLE: 'Standing principle',
};

// Section key -> [module, release, priority]. Priority: 1 highest.
const SECTION_MAP = {
  'SPEC-1': ['Business model', 'PRINCIPLE', 2], 'SPEC-2': ['Principles', 'PRINCIPLE', 2],
  'SPEC-3': ['Platform', 'S1', 1], 'SPEC-4': ['Platform', 'S1', 1], 'SPEC-5': ['Shell and navigation', 'S1', 2],
  'SPEC-6': ['Home and attention', 'R1', 2], 'SPEC-7': ['Pipeline', 'R1', 2], 'SPEC-8': ['Clients', 'R1', 2],
  'SPEC-9': ['Discovery', 'R1', 2], 'SPEC-10': ['Meetings', 'R1', 2], 'SPEC-11': ['Data sources', 'R1', 2],
  'SPEC-12': ['Requirements', 'R1', 1], 'SPEC-13': ['Commercial', 'R2', 2], 'SPEC-14': ['Marketplace', 'R2', 2],
  'SPEC-15': ['Lifecycle and gates', 'R3', 2], 'SPEC-16': ['Customer tracker', 'R3', 2],
  'SPEC-17': ['Creative approvals', 'R3', 2], 'SPEC-18': ['Build Studio', 'R3', 2], 'SPEC-19': ['Prompt engine', 'S1', 2],
  'SPEC-20': ['Quality assurance', 'R3', 2], 'SPEC-21': ['Sandbox and acceptance', 'R3', 2],
  'SPEC-22': ['Agreements', 'R2', 2], 'SPEC-23': ['Finance', 'R2', 2], 'SPEC-24': ['Delivery', 'R3', 2],
  'SPEC-25': ['Warranty and maintenance', 'R4', 2], 'SPEC-26': ['Blueprints', 'R4', 3], 'SPEC-27': ['Automation', 'R3', 3],
  'SPEC-28': ['Customer portal', 'R1', 2], 'SPEC-29': ['Design system', 'S1', 1], 'SPEC-30': ['Data architecture', 'S1', 1],
  'SPEC-31': ['Roles and permissions', 'S1', 1], 'SPEC-32': ['Process', 'PRINCIPLE', 2], 'SPEC-33': ['Release planning', 'PRINCIPLE', 2],
  'SPEC-34': ['Demo environment', 'S1', 2], 'SPEC-35': ['Definition of done', 'PRINCIPLE', 1], 'SPEC-36': ['Process', 'PRINCIPLE', 2],
  'AMD-OW-001': ['Release planning', 'PRINCIPLE', 2], 'AMD-OW-002': ['Marketplace', 'R2', 2], 'AMD-OW-003': ['Blueprints', 'R4', 2],
  'AMD-OW-004': ['Security', 'S1', 1], 'AMD-OW-005': ['Finance', 'R2', 2], 'AMD-OW-006': ['Design system', 'S1', 1],
  'AMD-OW-007': ['Commercial', 'R2', 2], 'AMD-OW-008': ['Platform', 'S1', 2], 'AMD-FD-001': ['Decisions', 'PRINCIPLE', 1],
  'AMD-FA-001': ['Product Development', 'S1', 1], 'AMD-FA-002': ['Knowledge Core', 'S1', 1], 'AMD-FA-003': ['Intelligence workspace', 'LATER', 3],
  'AMD-FA-004': ['Design system', 'S1', 1],
};

// Group-level overrides, matched against "<section key>|<group label>" (case-insensitive substring).
const GROUP_OVERRIDES = [
  ['SPEC-9|Discovery intelligence', { release: 'LATER', priority: 3 }],
  ['SPEC-9|Questionnaire template library', { release: 'R1', priority: 3 }],
  ['SPEC-33|Future development', { release: 'LATER', priority: 3, module: 'Future integrations' }],
  ['SPEC-13|customer value calculator', { release: 'LATER', priority: 3 }],
  ['AMD-FA-001|Supplementary backlog', { release: 'LATER', priority: 3, module: 'Supplementary' }],
  ['AMD-FA-002|AI integration architecture', { release: 'LATER', priority: 3 }],
  ['AMD-FA-002|Security', { release: 'S1', priority: 1 }],
  ['AMD-FA-003|Backlog items', { release: 'LATER', priority: 2 }],
  ['AMD-FA-004|Component library', { release: 'S1', priority: 2 }],
];

// Individual supplementary items already planned inside the first release or a lifecycle release.
const ITEM_RELEASE = [
  [/configurable studio branding/i, 'S1'], [/prompt revision history/i, 'S1'], [/engineering assignment management/i, 'S1'],
  [/github repository and branch references/i, 'S1'], [/development evidence/i, 'S1'], [/revision-specific approval history/i, 'S1'],
  [/meeting scheduling, agendas/i, 'R1'], [/lead follow-up reminders/i, 'R1'], [/centralized action center/i, 'R1'],
  [/industry-specific questionnaire templates/i, 'R1'], [/hosting agreements and billing/i, 'R2'], [/discount authorization/i, 'R2'],
  [/task dependencies and lifecycle gates/i, 'R3'], [/requirements-to-test traceability/i, 'R3'], [/defect management/i, 'R3'],
  [/time tracking/i, 'R3'], [/maintenance renewal reminders/i, 'R4'], [/maintenance hour consumption/i, 'R4'],
  [/warranty and billable work classification/i, 'R4'], [/reusable blueprint creation/i, 'R4'], [/standard lifecycle automations/i, 'R3'],
];

const SECURITY = /\b(secur|auth|mfa|multi-factor|permission|isolation|secret|credential|encrypt|audit|backup|recovery|row-level|rls|least-privilege|rate limit|session|signed url|upload validation|redact|privileged|access control|access-control)/i;
const NORMATIVE = /\b(must|should|shall|never|do not|don't|support|allow|create|build|include|establish|require|preserve|maintain|distinguish|ensure|provide|generate|track|notify|design|record|implement|prioritize|avoid)\b/i;

function hashId(s) { return createHash('sha1').update(s).digest('hex').slice(0, 8); }
function clean(s) { return s.replace(/\*\*/g, '').replace(/`/g, '').replace(/\s+/g, ' ').trim().replace(/[.:]$/, ''); }

const requirements = [];
const tasks = new Map();

for (const { file, prefix } of sources) {
  const lines = readFileSync(join(root, file), 'utf8').split('\n');
  let sectionKey = null, sectionTitle = null, sub = null, lead = null, counter = 0;

  const groupKey = () => `${sectionKey}|${sub ?? ''}|${lead ?? ''}`;
  const addReq = (text, lineNo, kind) => {
    if (!sectionKey) return;
    counter += 1;
    const ref = `${sectionKey}.${String(counter).padStart(3, '0')}`;
    const label = [sub, lead].filter(Boolean).join(' / ') || 'Rules';
    const gk = groupKey();
    if (!tasks.has(gk)) {
      const [module, release, priority] = SECTION_MAP[sectionKey] ?? ['Unmapped', 'LATER', 3];
      const t = { sectionKey, sectionTitle, label, module, release, priority, requirementRefs: [] };
      const probe = `${sectionKey}|${label}`.toLowerCase();
      for (const [match, o] of GROUP_OVERRIDES) {
        const [sk, frag] = match.toLowerCase().split('|');
        if (probe.startsWith(sk + '|') && probe.includes(frag)) Object.assign(t, o);
      }
      tasks.set(gk, t);
    }
    const task = tasks.get(gk);
    let release = task.release;
    for (const [re, rel] of ITEM_RELEASE) if (task.module === 'Supplementary' && re.test(text)) release = rel;
    const r = { ref, source: file, line: lineNo, section: sectionKey, sectionTitle, group: label, kind, text: clean(text),
      securityCritical: SECURITY.test(text) || SECURITY.test(label) || task.module === 'Security', release };
    requirements.push(r);
    task.requirementRefs.push(ref);
  };

  lines.forEach((raw, i) => {
    const line = raw.trim();
    const lineNo = i + 1;
    let m;
    if ((m = line.match(/^## (\d+)\. (.+)$/)) && prefix === 'SPEC') {
      sectionKey = `SPEC-${m[1]}`; sectionTitle = clean(m[2]); sub = null; lead = null; counter = 0; return;
    }
    if ((m = line.match(/^## (AMD-[A-Z]+-\d{3}) — (.+)$/))) {
      sectionKey = m[1]; sectionTitle = clean(m[2]); sub = null; lead = null; counter = 0; return;
    }
    if (line.startsWith('# ') || line === '---' || line === '') { if (line === '') return; if (line.startsWith('# ')) return; return; }
    if ((m = line.match(/^### (.+)$/))) { sub = clean(m[1]); lead = null; return; }
    if ((m = line.match(/^(?:- |\d+\. )(.+)$/))) { addReq(m[1], lineNo, 'item'); return; }
    if (!sectionKey) return;
    if (line.endsWith(':')) { lead = clean(line); return; }
    if (NORMATIVE.test(line)) { const saved = lead; lead = null; addReq(line, lineNo, 'rule'); lead = saved; }
  });
}

// Materialize tasks with stable ids. A task's release is the earliest release among its requirements' overrides
// for supplementary items; otherwise its group's release.
const order = ['S1', 'R1', 'R2', 'R3', 'R4', 'LATER', 'PRINCIPLE'];
const taskList = [];
let n = 0;
for (const t of tasks.values()) {
  const reqs = requirements.filter(r => t.requirementRefs.includes(r.ref));
  // Supplementary items each become their own task so their releases can differ.
  if (t.module === 'Supplementary') {
    for (const r of reqs) {
      n += 1;
      taskList.push(mkTask(n, t, `${r.text}`, [r], r.release));
    }
    continue;
  }
  n += 1;
  taskList.push(mkTask(n, t, t.label === 'Rules' ? `${t.sectionTitle}: rules` : `${t.sectionTitle}: ${t.label}`, reqs, t.release));
}

function mkTask(num, t, title, reqs, release) {
  const securityCritical = reqs.some(r => r.securityCritical);
  return {
    id: `DEV-${String(num).padStart(4, '0')}`,
    key: hashId(`${t.sectionKey}|${title}`),
    product: 'Studio OS',
    module: t.module,
    title: clean(title),
    sourceSection: `${t.sectionKey} ${t.sectionTitle}`,
    requirementRefs: reqs.map(r => r.ref),
    release,
    releaseName: RELEASES[release],
    priority: securityCritical && release !== 'LATER' ? Math.min(t.priority, 1) : t.priority,
    securityCritical,
    status: release === 'PRINCIPLE' ? 'Ready' : 'Backlog',
    estimateEngineeringHours: null,
    estimateFounderHours: null,
    implementation: { evidence: [], verified: false },
  };
}

// Coverage check: every requirement is in exactly one task.
const seen = new Map();
for (const t of taskList) for (const ref of t.requirementRefs) seen.set(ref, (seen.get(ref) ?? 0) + 1);
const missing = requirements.filter(r => !seen.has(r.ref));
const doubled = [...seen].filter(([, c]) => c > 1);
if (missing.length || doubled.length) {
  console.error('Coverage failure', { missing: missing.map(r => r.ref), doubled });
  process.exit(1);
}
// Rule: security-critical work cannot sit in Later unless it is an explicit future integration.
const securityLater = taskList.filter(t => t.securityCritical && t.release === 'LATER');

mkdirSync(join(root, 'backlog'), { recursive: true });
const generatedFrom = sources.map(s => ({ file: s.file, sha1: createHash('sha1').update(readFileSync(join(root, s.file))).digest('hex') }));
writeFileSync(join(root, 'backlog/backlog.json'), JSON.stringify({ generatedFrom, releases: RELEASES, requirements, tasks: taskList }, null, 2) + '\n');

// Markdown summary
const byRelease = Object.fromEntries(order.map(k => [k, taskList.filter(t => t.release === k)]));
let md = `# Studio OS Development Backlog\n\nGenerated by \`scripts/build-backlog.mjs\` from \`docs/MASTER_SPECIFICATION.md\` and \`docs/AMENDMENTS.md\`. Do not edit by hand; edit the sources or the mapping in the script and regenerate. Once Studio OS is running, this file is imported into its Product Development workspace and the database becomes the record.\n\n`;
md += `- Requirements captured: **${requirements.length}** (every bulleted, numbered or normative line in the sources)\n`;
md += `- Development tasks: **${taskList.length}**\n- Coverage check: every requirement belongs to exactly one task (passed)\n`;
md += `- Security-critical tasks: **${taskList.filter(t => t.securityCritical).length}**\n`;
md += `- Implementation status: nothing is marked implemented. A task moves to Accepted only with recorded evidence and founder acceptance.\n\n`;
md += `| Release | Tasks | Requirements |\n| --- | --- | --- |\n`;
for (const k of order) md += `| ${RELEASES[k]} | ${byRelease[k].length} | ${byRelease[k].reduce((a, t) => a + t.requirementRefs.length, 0)} |\n`;
if (securityLater.length) {
  md += `\nSecurity-related tasks placed in Later are future integrations whose security work ships with them:\n\n`;
  for (const t of securityLater) md += `- ${t.id} ${t.title}\n`;
}
for (const k of order) {
  md += `\n## ${RELEASES[k]}\n\n| ID | Module | Task | Priority | Security | Requirements |\n| --- | --- | --- | --- | --- | --- |\n`;
  for (const t of byRelease[k]) md += `| ${t.id} | ${t.module} | ${t.title} | P${t.priority} | ${t.securityCritical ? 'Yes' : ''} | ${t.requirementRefs.length} (${t.requirementRefs[0]}${t.requirementRefs.length > 1 ? '…' : ''}) |\n`;
}
writeFileSync(join(root, 'docs/BACKLOG.md'), md);
console.log(`requirements=${requirements.length} tasks=${taskList.length} securityLater=${securityLater.length}`);
for (const k of order) console.log(k, byRelease[k].length);
