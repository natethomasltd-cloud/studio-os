# Approved Amendments

Amendments to `MASTER_SPECIFICATION.md`. The master specification stays intact; these add to it or change how it is sequenced. Each bulleted item here is a backlog source, the same as a bulleted item in the master specification.

Source references used by the backlog: `AMD-OW-00n` (OVERWATCH architectural review, 2026-12-04), `AMD-FD-00n` (founder decision response, 2026-12-04), `AMD-FA-00n` (founder amendments, 2026-12-04).

---

## AMD-OW-001 — Thin complete lifecycle

Establish a thin but functional end-to-end customer lifecycle before extensively developing individual modules. Simplify the implementation, not the business process.

The initial lifecycle supports:

- Lead creation.
- Customer invitation.
- Customer profile.
- Published discovery questionnaire.
- Questionnaire completion.
- Meeting notes and decisions.
- Data source registry.
- Requirements checklist.
- Proposal generation.
- Scope approval.
- Agreement tracking.
- Manual payment verification.
- Customer project tracker.
- Development checklist.
- Prompt generation.
- Screenshot and branding approvals.
- Sandbox links.
- Testing checklist.
- Customer acceptance.
- Delivery checklist.
- Warranty tracking.
- Maintenance tracking.
- Basic support requests.

## AMD-OW-002 — Earlier enhancement marketplace

The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine:

- Centralized enhancement catalog.
- Customer-facing descriptions.
- Configurable pricing.
- Selective publication.
- Customer selection.
- Enhancement request submission.
- Internal feasibility review.
- Revised proposal or change order.
- Required commercial approval.
- Manual deposit verification.
- Development authorization.

Approved enhancements remain traceable to commercial scope, requirements, engineering tasks and acceptance criteria.

## AMD-OW-003 — Blueprint capture from the first engagement

Lightweight blueprint records begin with the first engagement. Each record captures:

- Industry.
- Blueprint version.
- Associated repository.
- Reusable modules.
- Standard requirements.
- Questionnaire templates.
- Database schema references.
- Implementation prompts.
- Test suite references.
- Standard pricing.
- Estimated implementation hours.
- Actual implementation hours.
- Customer-specific configuration.
- Known limitations.
- Associated deployments.

Do not duplicate confidential customer data, proprietary customer assets or credentials across deployments.

## AMD-OW-004 — Security and information integrity

Security acceptance criteria include:

- Cross-organization read, write and delete authorization tests.
- Cross-organization relationship integrity constraints.
- Explicit verification of server-side authorization and database policy enforcement.
- Protection against accidental row-level security bypass through privileged service credentials.
- Private file storage and restricted signed URL access.
- File upload validation.
- Mandatory MFA for studio staff and consequential financial approval actions.
- Secure credential management.
- Data retention and deletion policies.
- Backup restoration testing.
- Incident response documentation.
- Strict separation of development, preview, staging and production data.
- Audit-log redaction to prevent sensitive information and credentials from being duplicated into logs.
- Reliable financial reconciliation and commercial revision handling.

The transactional outbox provides retryable event delivery with idempotent business effects; it does not guarantee single execution. An unapproved draft requirement revision cannot invalidate or alter an accepted scope baseline. Full replacement quote revisions are distinct from incremental change orders.

## AMD-OW-005 — Financial visibility

Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand:

- Pipeline value.
- Contracted revenue.
- Deposits outstanding.
- Accounts receivable.
- Recurring maintenance revenue.
- Hosting revenue and expenses.
- Project profitability.
- Upcoming financial obligations.
- Available operating cash, where verified financial data is available.

## AMD-OW-006 — Visual development workflow

Preserve:

- Early deployed preview environments.
- Branch-specific previews.
- A visual component gallery.
- Founder approval of the design system.
- Functional desktop and mobile previews.
- Incremental visual review.

Preview environments never expose production customer data.

## AMD-OW-007 — Commercial licensing and maintenance

Studio intellectual property remains owned by the studio. Clearly distinguish:

- Implementation fees.
- Software usage licenses.
- Hosting agreements.
- Maintenance agreements.
- Customer-owned data, branding and content.
- Third-party software and licensing obligations.

Commercial terms for maintenance hours, warranty coverage, hosting responsibilities, renewal, cancellation, data export and customer handover are configurable. Generated agreements are never represented as attorney-approved.

## AMD-OW-008 — Infrastructure and portability

Document the real portability and migration requirements for PostgreSQL, authentication, storage, background jobs, deployment and transactional email. No claim of complete vendor independence. No paid infrastructure without founder approval.

---

## AMD-FD-001 — Founder decision response

- First-release scope approved in principle; 6–8 weeks is a target, not a fixed schedule. Security, integrity and architectural quality are not traded for the date.
- Founder involvement hours are tracked separately from engineering effort.
- Customer acquisition may begin before Studio OS is complete.
- Founder time allocation (adjustable): Studio OS 50%, Vigilem 30%, sales and customer acquisition 20%. UnitID and AreaID are not paused indefinitely.
- Repository: private `studio-os` under the `natethomasltd-cloud` GitHub account, independent of Vigilem and Clearbook, movable to a company organization later.
- Customer authentication: full MFA or a secure step-up mechanism for proposal acceptance, change orders and financial commitments; ordinary portal use does not require repeated authentication; MFA mandatory for studio staff.
- Customer application hosting: studio-managed by default, customer-managed when appropriate, billed separately from maintenance, environments isolated, ownership, access, cancellation, export and handover terms set before the first contract.
- Branding: studio name and domain undecided; implement configurable organization branding, logos, portal identity, email sender and domain settings; nothing hardcoded; studio identity independent of Vigilem.

---

## AMD-FA-001 — Self-managed product development

Studio OS becomes its own first internal development project and manages its continued development through its own workflows.

### Internal product management

- Product Development navigation item in the Command Center.
- Internal software products supported independently of commercial customer engagements.
- Studio OS is the initial internal product.
- Reuse the requirements, task, checklist, prompt generation, quality assurance, approval, attachment and release-management engines; no redundant systems for internal and external development.
- Internal products never require customer records, proposals, invoices, deposits or commercial agreements to progress.
- Internal development records never appear in customer portals.

### Master development backlog

- Import the complete master specification and approved amendments into a structured backlog; every original requirement represented.
- Reconcile the backlog against implemented functionality and verified test evidence.
- Include all incomplete, simplified, deferred and partially implemented capabilities.

Supplementary backlog items (supplements, does not replace, the master specification):

- Conditional questionnaire logic.
- Industry-specific questionnaire templates.
- Meeting scheduling, agendas, notes and decisions.
- AI-generated discovery briefings.
- Lead follow-up reminders.
- Upsell identification.
- Customer ROI calculators.
- Project profitability calculations.
- Estimated versus actual labor costs.
- Discount authorization.
- Recurring revenue projections.
- Hosting agreements and billing.
- Proposal and invoice PDF generation.
- Advanced payment milestone management.
- Task dependencies and lifecycle gates.
- Requirements-to-test traceability.
- Prompt revision history.
- Engineering assignment management.
- GitHub repository and branch references.
- Development evidence.
- Defect management.
- Time tracking.
- Customer document libraries.
- Notification center and email notifications.
- Meeting requests.
- Revision-specific approval history.
- Post-launch application dashboards.
- Company-wide calendar.
- Centralized action center.
- Employee and contractor management.
- Workload and capacity planning.
- Business expense tracking.
- Maintenance renewal reminders.
- Maintenance hour consumption.
- Warranty and billable work classification.
- Configurable studio branding.
- Standard lifecycle automations.
- Reusable blueprint creation and engagement initialization.
- Advanced automation configuration.
- Payment processing integrations.
- Electronic signature integrations.
- AI engineering agent dispatch.
- Automated deployment and blueprint replication.
- Accounting integrations.
- Advanced financial forecasting.

### Development task records

Each development item supports:

- Unique task ID.
- Product and module.
- Title and description.
- Original requirement reference.
- Business justification.
- Priority.
- Estimated effort.
- Actual effort.
- Dependencies.
- Implementation requirements.
- Acceptance criteria.
- Security and data integrity considerations.
- Assigned developer or AI agent.
- Repository, branch, commit and pull request references.
- Generated development prompts and revision history.
- Screenshots, attachments and preview links.
- Test evidence.
- Founder approval.
- Target release.
- Actual release.
- Status and activity history.

Statuses: Backlog, Ready, In Development, Blocked, Review, Testing, Accepted, Released, Deferred.

### Available Time

- The founder selects available time: 15 minutes, 30 minutes, 1 hour, 2 hours, 4 hours, or a custom duration.
- Recommend tasks by estimated effort, priority, dependency readiness, business impact and current status.
- Never recommend blocked tasks as immediately actionable.
- Distinguish estimated AI engineering effort from estimated founder involvement.
- Open a recommended task and generate a development prompt directly from it.

### Development prompt generation

Prompts are built from:

- Task requirements.
- Original specification references.
- Current architectural standards.
- Relevant database and component contracts.
- Dependencies.
- Existing implementation context.
- Security requirements.
- Acceptance criteria.
- Testing expectations.
- Documentation requirements.

Copy and export for Claude Code, Codex and other tools. Automatic agent dispatch is not required initially.

### Release management

- Product versions, release milestones, changelogs, completed features, known limitations, defects and deployment records.
- A feature is never marked released because an agent reports completion; it needs implementation evidence, applicable tests, founder acceptance and deployment verification.

### Minimum for the first release of this workspace

- Viewing the complete development backlog.
- Creating and editing development tasks.
- Prioritizing and filtering tasks.
- Recording dependencies and estimated effort.
- Generating development prompts.
- Recording implementation evidence.
- Updating task status.
- Tracking releases.

Governing principle: the first operational release is the point at which Studio OS becomes the authoritative workspace for its own continued improvement. No original requirement is silently discarded. Security-critical requirements are not deferred because a backlog exists.

## AMD-FA-002 — AI connectivity and Studio Knowledge Core

### Studio Knowledge Core

A centralized, versioned knowledge repository supporting:

- Founder directives and approved decisions.
- Company strategy and operating procedures.
- Product specifications.
- Architectural standards.
- Security and information integrity requirements.
- Brand identities and creative direction.
- Commercial and pricing standards.
- AI agent roles and instructions.
- Development history.
- Technical documentation.
- Relevant conversation summaries and imported documents.

Knowledge records support product association, category, source, revision history, approval status, access permissions and sensitivity classification. Authoritative approved information is distinguished from AI-generated recommendations and unapproved drafts. ChatGPT memory and Claude conversation history are not assumed reachable through an API; authoritative context is imported and maintained manually at first.

### Context-aware assignment generation

- Every development task has a Generate Assignment action.
- Recipients: OVERWATCH / ChatGPT (strategic review, requirements refinement, prompt preparation), Claude Code (architecture and implementation), Codex (engineering, independent review, testing and verification), custom agent.
- Assignments are built from the task, relevant knowledge records, product specifications, founder decisions, architectural standards, dependencies, implementation history and acceptance criteria.
- The founder inspects, includes or excludes context before export.
- Copy and export the complete assignment.
- Generated assignments and their context revisions are preserved for traceability.

### AI integration architecture

- Provider-independent interfaces for future AI connectivity.
- Future integrations: OpenAI API, Anthropic API, GitHub API, supported agent execution interfaces, Model Context Protocol (MCP).
- Designed for future authenticated MCP access so authorized tools may retrieve product context, read development tasks, submit implementation evidence and propose task updates.
- No unsupported integration is implemented or implied; API access is not equivalent to access to existing ChatGPT or Claude subscriptions or conversation histories.

### First-release requirements for this amendment

1. Knowledge record creation and management.
2. Product-specific context association.
3. Development task context selection.
4. Recipient-specific prompt templates.
5. Context-aware prompt generation.
6. Copy and export functionality.
7. Manual submission of agent results.
8. Assignment history and implementation evidence.

Direct AI API calls, MCP servers, automated agent dispatch and autonomous execution remain backlog items.

### Security

- Never expose secrets, credentials, unrelated customer information or confidential records to AI providers without appropriate authorization.
- External AI access is scoped, authenticated, auditable and revocable.
- AI agents may propose changes and submit evidence but never independently authorize financial commitments, production releases or consequential founder decisions.

## AMD-FA-003 — Native AI Intelligence Workspace

Long-term vision: native OpenAI and Anthropic integration inside the Command Center, through an Intelligence workspace where the founder communicates with, coordinates and delegates to multiple AI agents without leaving Studio OS.

### Intended capabilities

- Embedded conversational interfaces for OVERWATCH, Claude, Codex and future agents.
- Persistent, product-specific conversation threads.
- Shared access to authorized Studio Knowledge Core records.
- Context-aware development discussions.
- Multi-agent conversations and architectural reviews.
- Agent-to-agent assignment handoffs.
- Conversion of conversations into proposed requirements, tasks and founder decisions.
- Development assignment generation and dispatch.
- Implementation progress and evidence ingestion.
- Founder approval queues.
- AI usage, token consumption and cost monitoring.
- Configurable spending limits.
- Agent activity and audit history.

### Architectural direction

- Provider-independent AI integration through supported APIs, SDKs and Model Context Protocol interfaces.
- Studio OS owns conversation records, agent definitions, knowledge, tasks, decisions and operational history; providers are replaceable without losing authoritative company information.
- Conversational intelligence is separate from engineering execution; a model's reply is not a completed engineering assignment.
- Agents receive explicitly scoped permissions and relevant project context.
- AI-proposed actions are structured records reviewed and approved before execution.

### Backlog items (not in the first release)

1. Native OpenAI conversational integration.
2. Native Anthropic conversational integration.
3. Persistent AI conversation management.
4. Shared product knowledge retrieval.
5. Agent role and instruction management.
6. Multi-agent conversation orchestration.
7. Authenticated MCP server.
8. GitHub integration.
9. Engineering agent dispatch.
10. Agent execution monitoring.
11. Structured action proposals and founder approvals.
12. AI cost tracking and budget enforcement.

The first release keeps manual prompt export and result submission. No paid API service is provisioned without founder approval.

## AMD-FA-004 — Modular visual workspace

Studio OS presents information as a modular, bento-grid workspace with progressive disclosure. Tables remain for detailed data management but are not the primary experience. The underlying architecture, security policies, business logic and tests are unchanged.

### Visual language

- Command Center dark by default: navigation #101720, workspace #151C25, surfaces #202A36, borders #303D4C, accent #739AC1, primary text #F1F5F9, secondary text #9DAEBF.
- Client Portal light by default: navigation #FFFFFF, workspace #F3F5F8, surfaces #FFFFFF, borders #E0E6EC, accent #416D98, primary text #203B56, secondary text #68798A.
- Inter for primary typography; Manrope for display typography.
- Lucide iconography, restrained radii, subtle borders, minimal shadows.
- No excessive gradients, glassmorphism, neon accents or oversized decoration; a visual identity independent of Vigilem Systems.

### Component library

- Metric cells.
- Product cards.
- Project cards.
- Action center cells.
- Progress rings.
- Progress bars.
- Release timelines.
- Milestone trackers.
- Dependency visualizations.
- Status distribution charts.
- Activity feeds.
- Approval queues.
- Agent status cards.
- Financial summary cells.
- Calendar and upcoming event cells.
- Document and knowledge cards.
- Quick-action panels.
- Expandable detail panels.
- Empty states.
- Blocker and exception indicators.

### Screens

- Command Center cells: active products and releases, development progress, requirements and backlog summaries, founder action center, Available Time, blocked work, upcoming milestones, recent activity, AI and assignment activity; reserved space for future commercial cells without fabricated data.
- Product Development workspace: product identity, current release, progress, module cards, requirements coverage, review and testing status, dependencies, release roadmap, recent activity, recommended next actions; card, board and list views.
- Task detail as a visual workspace with contextual editing per cell.
- Available Time as a signature feature: prominent time selection, a recommended next action with its reasons, impact, founder and engineering time, dependencies and what it unblocks.
- Propose provisional time estimates in bulk, clearly identified as provisional and correctable by the founder.
- Assignment builder with recipient cards, context-selection cells, preview, revision history, export and evidence submission, prepared for future native AI integration.
- Knowledge Core as a categorized visual library with search and filtering.
- Responsive desktop and mobile layouts.
- Dashboard layouts designed so future customization, cell rearrangement and per-user workspace preferences need no architectural rework. Full drag-and-drop customization is not required yet.

## AMD-FA-005 — Work taxonomy and mobile Command Center

### Work taxonomy

- Distinguish governing standards, requirements, epics, executable tasks, acceptance criteria and defects.
- Preserve every original requirement.
- The development backlog consists of meaningful, executable assignments; architectural principles are not independent development tasks.
- Maintain complete traceability between requirements and implementation tasks.

### Layout corrections

- Board columns and cards never overlap.
- Cells size to their content; no large unnecessary empty space.

### Mobile Command Center

- A dedicated mobile Command Center optimized for quick approvals, Available Time, agent communication and notifications, rather than the desktop dashboard stacked vertically.

### Direction

- Continue toward deployment and the R1 commercial functionality: sales pipeline, customer records, discovery questionnaires, meetings and requirements management.
