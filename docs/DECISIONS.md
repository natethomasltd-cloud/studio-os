# Decision Log

Every architectural and commercial decision, with status. Approved decisions change only by a new entry that supersedes them. The full reasoning lives in the architecture plan (Claude Doc "Studio OS — Architecture & Implementation Strategy").

Status: Approved · Proposed · Open · Superseded

| ID | Decision | Why | Status |
| --- | --- | --- | --- |
| D-01 | Thin complete lifecycle (R0–R4) before deepening any module. 6–8 weeks is a target, not a fixed date; no cuts to security or integrity to hit it. Selling may start now. | Avoid building delivery tools while delivering a paid app (AMD-OW-001, AMD-FD-001) | Approved |
| D-02 | Next.js + TypeScript + PostgreSQL (Supabase) + Vercel, code on GitHub | Transactions, constraints and row policies; data and code portable | Approved in principle |
| D-03 | Private repo `studio-os` under `natethomasltd-cloud`; independent of Vigilem and Clearbook; movable to a company organization later | Founder decision | Approved |
| D-04 | One Engagement record from lead to warranty; Application outlives it | No duplicate history at conversion | Approved (OVERWATCH) |
| D-05 | One Quote engine: proposals, change orders, work orders | One place for price | Approved (OVERWATCH) |
| D-06 | Versioned scope baseline is the source of truth for what was bought | Ends scope arguments | Approved (OVERWATCH) |
| D-07 | Transactional outbox; code handlers first, admin-built rules later | Nothing lost, no extra vendor | Approved (OVERWATCH) |
| D-08 | Base44 is a design sketchpad, not the system of record for Studio OS | Base44 can't enforce the integrity rules | Approved (OVERWATCH) |
| D-09 | Delivered customer code is licensed, never sold; studio keeps all IP | Founder decision | Approved |
| D-10 | Customer apps built on Base44 or the coded stack, chosen per job | Founder decision | Approved |
| D-11 | Maintenance plans exclude hosting; hosting billed separately | Founder decision (see D-26) | Approved |
| D-12 | Internal-only data in tables customers can't read at all | Row policies don't hide columns | Approved (OVERWATCH) |
| D-13 | No paid infrastructure or paid API without founder approval | Founder instruction | Approved |
| D-14 | Demo organization is Ridgeline Waste, synthetic data only | No real customer data in demos | Approved |
| D-15 | One checklist engine with templates | Same evidence rules everywhere | Proposed |
| D-16 | Marketplace ships with R2, on the Quote engine | AMD-OW-002 | Proposed |
| D-17 | Blueprint records from engagement 1; Draft until reused | AMD-OW-003 | Proposed |
| D-18 | Proposal revisions replace; change orders add; accepted baselines never change | AMD-OW-004 | Proposed |
| D-19 | Outbox delivery is at-least-once with idempotent business effects | AMD-OW-004 | Proposed |
| D-20 | Money is a top-level nav item; cash only from a dated manual entry | AMD-OW-005 | Proposed |
| D-21 | Four environments; only production holds real data; production keys only in production | AMD-OW-004, 006 | Proposed |
| D-22 | Design handoff: Base44 sketches read through the connector, rebuilt on gallery components | AMD-OW-006 | Proposed |
| D-23 | Full MFA or secure step-up for proposal acceptance, change orders and financial commitments; none for ordinary portal use; staff MFA mandatory | Founder decision | Approved |
| D-24 | Fee types kept separate; commercial terms versioned and snapshotted per agreement | AMD-OW-007 | Proposed |
| D-25 | Portability documented per service; no claim of full vendor independence | AMD-OW-008 | Proposed |
| D-26 | Studio-managed hosting by default, customer-managed when it fits; billed separately; isolated per customer; terms set before the first contract | Founder decision | Approved |
| D-27 | Founder time: 50% Studio OS, 30% Vigilem, 20% sales; adjustable | Founder decision | Approved |
| D-28 | Branding is configuration: studio name, logo, portal identity, email sender and domain live in settings | Founder decision | Approved |
| D-29 | Founder hours and engineering hours tracked separately; parallel agent tracks on a frozen schema | Path to the 6–8 week target | Proposed |
| D-30 | **Workspace abstraction.** Requirements, tasks, checklists, prompts, assignments, test cases, defects, approvals, attachments and releases attach to a `workspace`. A workspace is either a customer `engagement` (belongs to an organization) or an internal `product` (no customer records). The portal can only ever see engagement workspaces of its own organization, and only published rows. | One set of engines for internal and customer development (AMD-FA-001) without letting internal work leak to customers | Proposed |
| D-31 | **First release is S1, self-hosting:** platform, Product Development and Knowledge Core. Customer lifecycle releases R1–R4 are then built and tracked inside Studio OS. | AMD-FA-001; fits the Monday objective; the customer lifecycle still follows D-01 | Proposed |
| D-32 | **Backlog is two-level and generated.** Every bulleted, numbered or normative line in the spec and amendments is a requirement with a stable reference; each belongs to exactly one development task. Coverage is checked by the generator. | No requirement silently dropped (AMD-FA-001) | Proposed |
| D-33 | **Knowledge Core** records are versioned, carry approval status (Approved, Draft, AI-generated) and a sensitivity level; assignments snapshot the exact revisions they used. | AMD-FA-002 traceability; authoritative vs draft is explicit | Proposed |
| D-34 | **AI is provider-independent and Studio OS owns the records.** Schema includes agents, conversations, messages, action proposals and AI usage from S1; no provider is called until a paid API is approved. A model's reply never completes an engineering task; agents propose, people approve. | AMD-FA-002, AMD-FA-003, without refactoring later | Proposed |
| D-35 | **Data access runs as the signed-in user.** The app connects to Postgres and, inside each transaction, switches to role `authenticated` with the user's claims, so row-level security governs every screen. The pool is private to `src/lib/db.ts`; no request path runs privileged queries. Works the same on Supabase and plain Postgres (portable to Azure). | One security boundary, tested once (AMD-OW-004) | Proposed |
| D-36 | **Development sign-in uses synthetic users and is impossible in production builds.** Supabase Auth with MFA replaces it in S1-08 once the free-tier project exists. | Build and review now without real accounts | Proposed |
| D-37 | **Dashboards are bento grids defined as data.** Each page lists its cells and sizes in `src/lib/layouts.ts`; cells are self-contained components on shared semantic tokens. Per-user layouts later store that list, with no change to cells. | AMD-FA-004 customization without rework | Proposed |
| D-38 | **Two themes, one token set.** Command Center dark by default; Client Portal light (`.theme-portal`). Components use semantic tokens only. Inter body, Manrope display, Lucide icons, self-hosted fonts (no runtime font requests). | AMD-FA-004 | Proposed |
| D-39 | **Provisional estimates.** Studio OS may propose estimates from a task's size and risk; they are flagged provisional, rank slightly lower, and become real when a person saves or confirms them. | AMD-FA-004 Available Time | Proposed |
| D-40 | **Current-release work ranks first in Available Time.** The earliest unreleased release gets a boost; Later work is pushed down. | Keeps recommendations aimed at what ships next | Proposed |
| D-41 | **Work taxonomy; supersedes D-32.** Every spec line is typed: *standard* (governing rule, never a task, compiled into the approved "Governing standards" knowledge record), *requirement* (a capability, traced to at least one task) or *context* (background). Requirements group into epics (section × release). Tasks are *executable* (written in a release plan with estimates, dependencies and acceptance criteria) or *draft* (generated so no requirement goes untraced; can't be started or recommended until refined). The generator fails on an untraced requirement, a standard filed as a deliverable, or a dangling dependency; the database enforces the last two. | AMD-FA-005: a backlog of executable work with full traceability | Proposed |
| D-42 | **Acceptance criteria are rows.** Each is met only against verified evidence on the same task, by staff with a verifying role; acceptance is blocked while any criterion is unmet. | Turns "done" into a checklist an auditor can follow | Proposed |
| D-43 | **Defects are first-class.** Auto-numbered DEF-nnn, severity, steps/expected/actual, the task and release they were found in, and a required resolution to close. An open critical defect blocks its release. | SPEC-20, supplementary "defect management" | Proposed |
| D-44 | **Hosted identity is Supabase Auth: email and password, plus an authenticator-app (TOTP) second factor required for all studio staff.** Accounts are invitation-only (public sign-up off). Sessions are verified server-side (`getClaims`) and passed to Postgres as claims; data never goes through Supabase's Data API. Staff pages redirect to the second-factor check; staff actions refuse without it. | S1-08, AMD-OW-004; free tier | Proposed |
| D-45 | **Database deploys run from GitHub Actions, after all tests pass, on main.** `scripts/deploy-db.mjs` applies migrations against a checksum ledger (`ops.migrations`; an applied migration that changed aborts), imports the Studio OS backlog once, provisions the founder by email on request, then verifies RLS and cross-organization isolation in a rolled-back transaction. Credentials live only in GitHub and Vercel secret stores. TLS to the database always verifies the provider's CA; there is no skip-verification mode. | S1-17; credentials never pass through agents or the repo | Proposed |
| D-46 | **The hosted environment is development** (founder decision, 2026-12-04) even though Vercel labels it production. No real customer data goes into it. | Founder instruction | Accepted |
| D-47 | **MissionForm is a product workspace (MF) in Studio OS; its code lives in its own repository.** Studio OS holds the plan, tasks, criteria and evidence (`products/missionform/`, generated `supabase/bootstrap/missionform.sql`). The product is one codebase on one Postgres database with church-level row-level security, relational records for identity, permissions and history, and JSON only for content and pathway definitions. | MissionForm Founder Authorization 001; D-30 | Proposed |
| D-48 | **MissionForm, UnitID and AreaID share founder build time equally, a third each** (founder decision, 2026-12-07). Supersedes the 40/40/20 proposal in HQ D-002 for these three. MissionForm code lives in its own repository, `natethomasltd-cloud/missionform` (F-02). | MissionForm founder decisions F-01, F-02 | Accepted |
| D-49 | **12 founder hours a week each to MissionForm, UnitID and AreaID** (founder decision, 2026-12-08), completing D-48. At that rate MissionForm's pilot founder work (about 69 hours) takes about six weeks. | Founder decision F-01 | Accepted |
| D-50 | **MissionForm knowledge is approved by named approvers per kind of document** (F-07, founder decision 2026-12-08): churches name who approves belief, culture, operations, safeguarding, emergency and reference content; editors and admins who aren't named can't approve. Recorded in the product as MF-D-15. | MissionForm founder decision F-07 | Accepted |
| D-51 | **MissionForm paid hosting starts when a pilot church is named** (F-04, founder decision 2026-12-08), the week before real church data goes in; development stays on free plans until then. Recorded in the product as MF-D-16. | MissionForm founder decision F-04 | Accepted |
