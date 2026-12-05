# MASTER DEVELOPMENT DIRECTIVE — STUDIO OS

## 1. Executive overview

Act as a senior software architect, full-stack engineer, enterprise product designer, security engineer and business systems analyst.

Design and build a comprehensive software development operating system, temporarily named **Studio OS**.

Studio OS will be the operational foundation of a productized custom software development company that builds, delivers, maintains and expands bespoke business applications.

The company's commercial model consists of:

- Custom business applications priced generally between $5,000 and $10,000+, depending on scope.
- Annual maintenance agreements generally priced between $750 and $1,000.
- A limited 60-day post-launch warranty.
- Additional revenue through optional modules, integrations, enhancements and change orders.
- Reusable industry-specific application blueprints.
- AI-assisted software development using tools such as Claude Code, Codex and Base44.

The long-term objective is to generate sufficient cash flow to finance employees, shared engineering resources and the development of Vigilem Systems, a separate public safety software ecosystem.

The founder wants to concentrate on business discovery, conceptualization, creative direction, solution architecture and strategic approvals rather than manually managing every administrative and technical detail.

Studio OS must make that possible.

## 2. Product philosophy

Studio OS is not simply a CRM, project management tool or customer portal.

It is an interconnected software delivery operating system that manages the entire customer lifecycle from initial lead through discovery, development, delivery, maintenance and future expansion.

Think of the following concepts combined:

- Domino's Pizza Tracker for customer-facing project visibility.
- Planning Center for cohesive modular organization.
- Linear for engineering workflow management.
- HubSpot for sales pipeline management.
- A premium creative agency client portal.
- A configurable software enhancement marketplace.
- An AI-assisted engineering command center.

The foundational operating principles are:

**Every requirement has an origin. Every task has an owner. Every approval has a record. Every project has a next action.**

The system must proactively identify incomplete tasks, missing information, overdue obligations, unresolved dependencies and outstanding approvals.

The founder should never have to rely on memory to ensure a project progresses correctly.

## 3. Architectural priorities

Prioritize the following above development speed:

### Scalability

- Modular, extensible architecture.
- Reusable components and services.
- Support for multiple employees, contractors and AI engineering agents.
- Support for hundreds or thousands of customer organizations.
- Support for multiple projects per organization.
- Configurable workflows rather than hardcoded processes.
- Versioned industry blueprints.
- Extensible integration architecture.
- Ability to replace individual services without rebuilding the entire application.

### Information integrity

- Establish authoritative sources of truth for every record.
- Avoid duplicating information across modules.
- Use relational integrity and appropriate database constraints.
- Maintain immutable historical records of approvals and signed agreements.
- Preserve historical pricing and scope revisions.
- Maintain traceability from discovery through implementation and acceptance.
- Prevent unauthorized or accidental scope changes.
- Use transactional operations for consequential multi-record updates.
- Ensure automated events are idempotent and cannot create duplicate invoices, requirements or tasks.
- Maintain complete activity and audit histories.

### Security

- Strong authentication.
- Server-enforced role-based access control.
- Strict customer organization data isolation.
- Least-privilege access.
- Secure file storage.
- Encryption in transit and at rest where supported.
- Dedicated secrets management.
- Secure session management.
- Input validation and protection against common web vulnerabilities.
- Appropriate rate limiting.
- Backup and recovery procedures.
- Secure customer invitations.
- Multi-factor authentication support.
- Auditable administrative actions.
- No exposure of internal commercial or engineering information to customers.

Never rely solely on frontend visibility restrictions for authorization.

Do not use real customer data in development or demonstration environments.

## 4. Application structure

Build two distinct but interconnected application experiences.

### A. Studio Command Center

The internal administrative and operational platform used by the founder, employees, contractors and authorized engineering personnel.

### B. Client Experience Portal

The forward-facing customer platform used by prospective customers, business owners, authorized decision-makers and designated customer representatives.

Both experiences must operate from the same authoritative underlying data architecture.

Changes made internally should automatically appear in the appropriate customer-facing views when published or otherwise authorized.

Customers must never have access to internal margins, engineering prompts, private sales notes, employee information, security credentials or confidential information belonging to other organizations.

## 5. Internal navigation

Establish the following primary internal navigation structure:

1. Command Center
2. Sales Pipeline
3. Organizations
4. Projects
5. Discovery Studio
6. Requirements
7. Proposal Studio
8. Enhancement Catalog
9. Creative Studio
10. Build Studio
11. Quality Assurance
12. Delivery
13. Blueprint Library
14. Finance
15. Service Desk
16. Calendar
17. Automation
18. Administration

Organize the interface intelligently. Avoid overwhelming the user with unnecessary top-level navigation.

Use contextual project navigation and appropriate grouping.

## 6. Internal Command Center

Create a highly polished operational dashboard that immediately communicates the state of the company.

Include:

- Total sales pipeline value.
- Weighted pipeline value.
- Active leads.
- Active customers.
- Contracted project revenue.
- Outstanding deposits.
- Outstanding invoices.
- Annual maintenance revenue.
- Active development projects.
- Upcoming meetings.
- Upcoming deadlines.
- Projects awaiting customer action.
- Projects awaiting internal action.
- Projects with unresolved dependencies.
- Overdue tasks.
- Pending approvals.
- Warranty expirations.
- Maintenance renewals.
- Project profitability indicators.
- Recent activity.
- Upcoming delivery commitments.

Include a prioritized **Requires Your Attention** section.

This section should aggregate actionable items from across the platform and allow the founder to navigate directly to the relevant record.

Every actionable item should have:

- Description.
- Associated customer or project.
- Responsible party.
- Priority.
- Due date.
- Current status.
- Recommended next action.

The dashboard should answer:

- What needs my attention?
- Where is every project?
- What is preventing progress?
- What money is outstanding?
- What obligations are approaching?
- What should I do next?

## 7. Sales pipeline and CRM

Build a configurable visual sales pipeline with drag-and-drop functionality where appropriate.

Default stages:

- Identified lead.
- Initial contact.
- Qualified.
- Discovery invitation sent.
- Discovery questionnaire pending.
- Discovery questionnaire completed.
- Discovery meeting scheduled.
- Solution planning.
- Proposal preparation.
- Proposal submitted.
- Negotiation.
- Contracted.
- Closed won.
- Closed lost.
- On hold.

Every opportunity must include:

- Organization.
- Industry.
- Primary contact.
- Additional contacts.
- Lead source.
- Estimated project value.
- Probability of conversion.
- Expected closing date.
- Identified business problems.
- Existing software.
- Sales notes.
- Communication history.
- Meeting history.
- Follow-up schedule.
- Next action.
- Assigned personnel.
- Potential enhancements.
- Associated documents.
- Customer portal invitation status.

Moving a lead between stages must trigger appropriate workflow actions and validation.

Converting an opportunity into a contracted project must preserve its entire discovery history.

Do not require information to be entered twice.

## 8. Organization and customer records

Every customer organization should have a persistent master record.

Allow customers to maintain their own business profile through their portal.

Include:

- Legal business name.
- DBA.
- Industry.
- Website.
- Business addresses.
- Locations.
- Employee count.
- Business description.
- Primary contact.
- Billing contact.
- Technical contact.
- Authorized decision-makers.
- Authorized approvers.
- Communication preferences.
- Business hours.
- Branding assets.
- Existing software platforms.
- Associated projects.
- Associated applications.
- Agreements.
- Invoices.
- Maintenance agreements.
- Support history.

Support multiple projects and applications under a single organization.

## 9. Discovery Studio

Build a comprehensive questionnaire creation, publishing and analysis system.

### Questionnaire builder

Support:

- Short text.
- Long text.
- Multiple choice.
- Multiple selection.
- Dropdowns.
- Numerical values.
- Currency.
- Dates.
- File uploads.
- URLs.
- Repeating field groups.
- Conditional questions.
- Required and optional questions.
- Section headings.
- Instructions.
- Save and resume.
- Progress tracking.

Allow questionnaires to be:

- Created.
- Duplicated.
- Versioned.
- Saved as templates.
- Assigned to industries.
- Customized for individual customers.
- Published to customer portals.
- Unpublished when appropriate.
- Reviewed internally.

Published questionnaires must retain their version history.

Customer responses must remain associated with the exact questionnaire version they completed.

### Questionnaire template library

Create initial templates for:

- Universal business discovery.
- Waste management.
- Construction.
- Landscaping.
- Restaurants.
- Property management.
- Professional services.
- Small manufacturing.
- Data source assessment.
- Integration assessment.
- Branding and visual preferences.

### Discovery categories

Questionnaires should identify:

- Current business operations.
- Existing workflows.
- What currently works well.
- What does not work well.
- Repetitive administrative tasks.
- Operational bottlenecks.
- Existing software.
- Software subscription costs.
- Manual data entry.
- Duplicate information.
- Data sources.
- Available integrations.
- Reporting requirements.
- Desired automation.
- User roles.
- Access requirements.
- Desktop, mobile and tablet usage.
- Field operations.
- Security requirements.
- Business objectives.
- Budget expectations.
- Desired implementation timeline.

### Discovery intelligence

Design an AI-assisted analysis framework that can transform submitted questionnaire responses into a structured internal discovery brief.

The brief should identify:

- Business problems.
- Existing strengths.
- Workflow inefficiencies.
- Missing information.
- Follow-up questions.
- Potential integrations.
- Automation opportunities.
- Recommended application modules.
- Potential enhancements.
- Technical risks.
- Commercial opportunities.
- Preliminary solution architecture.

AI-generated findings must remain drafts until reviewed by authorized studio personnel.

## 10. Meeting and consultation management

Create a dedicated meeting management system associated with organizations, opportunities and projects.

Include:

- Meeting scheduling.
- Meeting purpose.
- Participants.
- Agenda.
- Discovery brief.
- Questions requiring clarification.
- Meeting notes.
- Decisions.
- Action items.
- Follow-up tasks.
- Customer commitments.
- Internal commitments.
- Associated requirements.
- Associated enhancement requests.

Allow meeting summaries to be selectively published to customers.

Provide a structured workflow for converting meeting findings into requirements, tasks and commercial opportunities.

## 11. Data source and integration registry

Create a dedicated data source registry for each project.

Every data source should include:

- Source name.
- Provider.
- Business purpose.
- Data owner.
- Source of truth designation.
- Data types.
- Access method.
- API availability.
- Webhook availability.
- Authentication method.
- Read/write permissions.
- Synchronization direction.
- Synchronization frequency.
- Rate limits.
- Data sensitivity.
- Retention requirements.
- Integration costs.
- Technical feasibility.
- Responsible party.
- Access authorization status.
- Testing status.
- Fallback strategy.
- Documentation links.

Support data sources such as:

- Excel.
- Google Sheets.
- CSV.
- Existing databases.
- REST APIs.
- GraphQL APIs.
- Webhooks.
- RSS feeds.
- Accounting platforms.
- CRM platforms.
- Payroll platforms.
- GPS providers.
- Email services.
- Manual entry.
- Scheduled file imports.

Do not store credentials or API secrets in ordinary project records.

Unverified integrations must be clearly distinguished from confirmed integrations.

## 12. Requirements management engine

This is a foundational component.

Create a centralized requirements register for every project.

Each requirement must have:

- Unique identifier.
- Title.
- Description.
- Business justification.
- Originating discovery response.
- Originating meeting or decision.
- Requirement category.
- Priority.
- Functional or nonfunctional classification.
- Acceptance criteria.
- Dependencies.
- Associated data sources.
- Associated application module.
- Associated pricing component.
- Scope status.
- Approval status.
- Implementation status.
- Testing status.
- Assigned owner.
- Revision history.

Support requirement categories including:

- Functional.
- User experience.
- Branding.
- Data.
- Integration.
- Security.
- Accessibility.
- Performance.
- Reporting.
- Infrastructure.
- Compliance.
- Maintenance.

Support requirements being:

- Proposed.
- Under review.
- Approved.
- Rejected.
- Deferred.
- Included in scope.
- Optional enhancement.
- In development.
- Implemented.
- Tested.
- Accepted.

Allow requirements to generate engineering tasks and acceptance test cases.

Do not automatically treat questionnaire responses as approved requirements.

Maintain complete traceability:

Discovery response → Business problem → Requirement → Commercial approval → Engineering task → Test case → Customer acceptance.

Approved requirements must be versioned and protected against silent modification.

## 13. Proposal Studio and pricing engine

Build a configurable proposal and pricing system.

Support:

- Base application packages.
- Individual modules.
- Optional enhancements.
- Integration fees.
- Data migration.
- Custom development.
- Training.
- Hosting.
- Annual maintenance.
- Discounts.
- Taxes where applicable.
- Recurring third-party costs.
- Payment milestones.
- Deposits.
- Change orders.

Establish a centralized pricing catalog.

Each pricing component should contain:

- Standard retail price.
- Minimum authorized price.
- Estimated delivery cost.
- Estimated development hours.
- Complexity adjustments.
- Dependencies.
- Maintenance implications.
- Customer-facing description.
- Internal notes.
- Applicable industries.

Initial example pricing:

- Essential application: $5,000.
- Professional application: $7,500.
- Business systems: $10,000+.
- Standard maintenance: $750 annually.
- Priority maintenance: $1,000 annually.

All prices must be configurable.

Do not hardcode commercial policies into application logic.

Include an internal customer value calculator that estimates:

- Labor hours recovered.
- Productive capacity recovered.
- Existing software expenses eliminated.
- Avoidable operational errors.
- Estimated economic benefit.
- Estimated payback period.

Clearly distinguish estimated benefits from guaranteed cash savings.

Generate professional customer-facing proposals with:

- Executive summary.
- Identified business problems.
- Proposed solution.
- Included features.
- Optional enhancements.
- Exclusions.
- Project timeline.
- Investment.
- Payment schedule.
- Maintenance options.
- Acceptance criteria.
- Relevant terms.

Preserve every proposal revision.

## 14. Customer enhancement marketplace

This is a major commercial feature and must be treated as a core module.

Create a personalized customer-facing enhancement marketplace.

Customers should be able to browse additional capabilities that are relevant to their business and existing application.

Each enhancement should display:

- Name.
- Description.
- Business benefit.
- Features.
- Screenshots.
- Demonstration links.
- One-time price or estimated price.
- Recurring costs, if applicable.
- Compatibility.
- Dependencies.
- Estimated delivery implications.
- Maintenance implications.

Example enhancements:

- Automated customer notifications.
- Accounting integrations.
- Customer self-service portals.
- Advanced reporting.
- Mobile field operations.
- Digital inspections.
- Employee timekeeping.
- Multi-location functionality.
- Document generation.
- Automated workflows.
- Customer communication tools.
- Inventory management.

Allow internal personnel to:

- Create enhancements.
- Set pricing.
- Assign industry compatibility.
- Establish dependencies.
- Associate reusable engineering assets.
- Publish enhancements globally.
- Publish enhancements selectively.
- Recommend enhancements to specific customers.
- Unpublish unavailable enhancements.

The customer should be able to select multiple enhancements and see:

- Individual enhancement pricing.
- Combined additional investment.
- Estimated deposit.
- Revised project investment.
- Potential recurring expenses.

Selecting an enhancement is a request, not an automatic contractual commitment.

### Enhancement request workflow

When a customer submits an enhancement request:

1. Create an internal enhancement request record.
2. Notify the appropriate studio personnel.
3. Generate a technical feasibility review task.
4. Initiate a consultation scheduling workflow.
5. Generate draft enhancement requirements.
6. Determine dependencies and timeline implications.
7. Prepare a revised proposal or change order.
8. Request customer approval.
9. Obtain required agreement or amendment.
10. Generate the applicable deposit or invoice.
11. Verify payment when required.
12. Authorize development.
13. Update approved requirements.
14. Generate engineering tasks.
15. Generate acceptance test cases.
16. Update customer-facing project milestones.
17. Update project financial records.

These updates must be coordinated through reliable, auditable transactions and workflow events.

### Phase-dependent payment rules

Support configurable payment rules based on project stage.

Example defaults:

- Discovery: include enhancement in initial proposal.
- Proposal pending: revise proposal.
- Contracted: 50% enhancement deposit.
- Design: 50% enhancement deposit.
- Development: 50% enhancement deposit.
- Testing: 75% enhancement deposit.
- Ready for launch: 100% or separate scheduled work.
- Post-launch: new enhancement work order.

These are proposed commercial defaults, not permanent policies.

Support authorized exceptions and record the reason for every exception.

## 15. Project lifecycle engine

Create a configurable project lifecycle with mandatory completion gates.

Default internal phases:

1. Lead qualification.
2. Discovery.
3. Solution planning.
4. Commercial approval.
5. Creative design.
6. Development.
7. Quality assurance.
8. Customer acceptance.
9. Production delivery.
10. Warranty.
11. Maintenance.

Each phase must support:

- Required tasks.
- Optional tasks.
- Assigned owners.
- Dependencies.
- Due dates.
- Required documents.
- Required approvals.
- Payment requirements.
- Completion criteria.
- Customer-facing descriptions.
- Internal descriptions.
- Automated notifications.
- Authorized exceptions.

Do not permit ordinary progression when mandatory completion criteria are unsatisfied.

Exceptions must require appropriate permissions and an audit record.

Security-critical gates should not be casually bypassable.

Support parallel workstreams when dependencies permit.

## 16. Customer-facing project tracker

The customer-facing project tracker is a primary design feature.

Take inspiration from the Domino's Pizza Tracker, but create a sophisticated, professional enterprise software experience.

The customer should immediately understand:

- Where their project currently stands.
- What has been completed.
- What is currently being worked on.
- What happens next.
- What requires their attention.
- Whether any dependencies are outstanding.
- When the project is expected to be delivered.

Simplified customer-facing phases:

- Discovery.
- Planning.
- Design.
- Development.
- Testing.
- Launch.
- Warranty and support.

Allow customers to select individual phases to view:

- Phase description.
- Completed milestones.
- Current milestones.
- Upcoming milestones.
- Relevant files.
- Relevant approvals.
- Progress updates.
- Customer action items.

Project progress must be derived from meaningful milestones and verified work rather than arbitrary percentages.

Do not allow the interface to falsely communicate that a project is nearly complete when critical dependencies remain unresolved.

Show estimated delivery dates with appropriate uncertainty.

Include a chronological activity feed.

Allow internal personnel to publish customer-friendly progress updates.

## 17. Creative Studio and approval center

Build a visual asset review and approval system.

Support:

- Logos.
- Brand concepts.
- Color palettes.
- Typography.
- Application screenshots.
- Desktop layouts.
- Mobile layouts.
- Individual application pages.
- Workflow diagrams.
- Interactive prototypes.
- Demonstration videos.
- Sandbox links.

Internal users must be able to:

- Upload assets.
- Organize assets by project and category.
- Create revisions.
- Add descriptions.
- Publish assets for customer review.
- Request approval.
- Set approval deadlines.
- Withdraw outdated review requests.

Customers must be able to:

- View assets.
- Compare revisions.
- Leave comments.
- Request changes.
- Approve specific revisions.
- Reject specific revisions.
- Review approval history.

Every approval must identify:

- Exact asset revision.
- Approving person.
- Approval authority.
- Timestamp.
- Associated feedback.
- Associated project and requirement.

Approving a screenshot does not automatically approve functionality or authorize additional commercial scope.

## 18. Build Studio

Create an internal engineering workspace.

Development checklists should be generated from:

- Universal engineering standards.
- Approved project requirements.
- Industry blueprints.
- Selected enhancements.
- Data sources.
- Integration requirements.
- Security requirements.
- Deployment requirements.

Default development workstreams:

### Foundation

- Repository creation.
- Development environment.
- Database architecture.
- Authentication.
- Authorization.
- User roles.
- Logging.
- Application configuration.

### Application development

- Navigation.
- Dashboard.
- Core modules.
- Customer-specific features.
- Reporting.
- Mobile responsiveness.
- Workflow automation.

### Data and integrations

- Source validation.
- Data migration.
- API integrations.
- Synchronization.
- Error handling.
- Reconciliation.

### Quality and security

- Functional testing.
- Access-control testing.
- Data isolation testing.
- Integration testing.
- Backup verification.
- Recovery testing.
- Performance review.
- Accessibility review.
- Defect resolution.

### Delivery preparation

- Production configuration.
- Documentation.
- Training.
- Customer acceptance.
- Deployment approval.

Each task should support:

- Unique identifier.
- Associated requirement.
- Assigned person or agent.
- Dependencies.
- Estimated effort.
- Actual effort.
- Status.
- Priority.
- Due date.
- Repository links.
- Branch references.
- Commit references.
- Pull request references.
- Screenshots.
- Test evidence.
- Completion notes.

Do not allow AI-generated completion claims to substitute for required verification evidence.

## 19. AI prompt generation engine

Build a prompt generation studio capable of assembling project-specific engineering directives.

Support target environments including:

- Claude Code.
- Codex.
- Base44.
- Other configurable AI development environments.

Support prompt types including:

- Architecture planning.
- Complete application build.
- Individual module development.
- Integration development.
- Database design.
- UI/UX implementation.
- Security review.
- Quality assurance.
- Defect correction.
- Deployment preparation.
- Documentation generation.

Allow users to select context from:

- Business profile.
- Discovery findings.
- Approved requirements.
- Acceptance criteria.
- Branding specifications.
- Approved screenshots.
- Data source registry.
- Integration specifications.
- Industry blueprints.
- Engineering standards.
- Security standards.
- Existing implementation evidence.

Generate complete, actionable prompts containing actual approved project context.

Support:

- Copy to clipboard.
- Markdown export.
- Text export.
- Structured JSON export where useful.
- Prompt history.
- Prompt revisions.
- Associated engineering tasks.
- Target environment.
- Execution status.
- Implementation results.

Do not include secrets, unauthorized customer information or unrelated private data in generated prompts.

Do not assume that external AI agents can be automatically dispatched unless an authorized integration actually exists.

## 20. Quality assurance engine

Create a comprehensive testing and defect management system.

Each test case should include:

- Unique identifier.
- Associated requirement.
- Test description.
- Preconditions.
- Test steps.
- Expected result.
- Actual result.
- Environment.
- Status.
- Severity.
- Evidence.
- Tester.
- Timestamp.

Support:

- Functional tests.
- Regression tests.
- Security tests.
- Integration tests.
- Data integrity tests.
- Accessibility tests.
- Performance tests.
- User acceptance tests.

Create a defect registry.

Clearly distinguish:

- Defects.
- Feature requests.
- Scope changes.
- Third-party issues.
- Known limitations.

Critical unresolved defects must prevent production authorization.

## 21. Sandbox and customer acceptance

Provide a dedicated customer-facing application preview area.

Support:

- Sandbox URL.
- Secure access instructions.
- Build version.
- Release notes.
- Known limitations.
- Features available for testing.
- Customer acceptance checklist.
- Feedback submission.
- Screenshot attachments.
- Defect reporting.
- Enhancement requests.

Customers should be able to verify agreed workflows individually.

Customer acceptance must be associated with:

- Approved requirements.
- Specific build version.
- Authorized approver.
- Acceptance date.
- Outstanding exceptions.
- Relevant test evidence.

Use secure sandbox environments with synthetic or appropriately authorized test data.

## 22. Agreements and commercial documentation

Create a centralized agreement and document management system.

Support:

- Mutual NDA.
- Master Services Agreement.
- Statement of Work.
- Intellectual property agreement.
- Data processing agreement.
- Change orders.
- Contract amendments.
- Acceptance certificates.
- Limited warranty agreements.
- Maintenance agreements.
- Hosting agreements.
- Termination and handover documents.

Allow reusable document templates.

Support document versioning, customer review, external signature integration and manual verification of externally signed documents.

Do not present generated legal templates as attorney-approved.

Preserve signed documents and historical revisions.

## 23. Financial management

Build a project-level financial management system.

Include:

- Original contract value.
- Approved enhancements.
- Approved change orders.
- Revised contract value.
- Deposits required.
- Deposits received.
- Invoices.
- Payments.
- Outstanding balances.
- Recurring maintenance revenue.
- Hosting revenue and expenses.
- Third-party expenses.
- Estimated labor.
- Actual labor.
- Contractor costs.
- Estimated project margin.
- Actual project margin.

Support configurable milestone payments.

Example default:

- 50% upon agreement.
- 25% upon working demonstration.
- 25% upon acceptance.

Financial records must be auditable.

Use appropriate currency precision.

Do not store raw payment card information.

Integrate with established payment providers when appropriate.

For the initial implementation, support manual invoice and payment verification if payment integrations are not yet configured.

Do not attempt to replace a complete accounting platform.

## 24. Delivery and handover

Create a formal delivery workflow.

Include:

- Production application URL.
- Production version.
- Deployment date.
- Hosting arrangements.
- Infrastructure ownership.
- Application ownership.
- Customer access.
- User documentation.
- Administrative documentation.
- Training resources.
- Backup procedures.
- Recovery procedures.
- Data export procedures.
- Support instructions.
- Warranty terms.
- Maintenance agreement.

Establish a production readiness gate.

Required checks should include:

- Approved scope implemented.
- Required testing completed.
- Security requirements satisfied.
- Critical defects resolved.
- Backup and recovery verified.
- Customer acceptance recorded.
- Commercial requirements satisfied.
- Deployment authorization recorded.

## 25. Warranty and maintenance

After launch, the customer portal should transition into an ongoing application ownership and support experience.

Include:

- Production application access.
- Current application version.
- Release history.
- Warranty start date.
- Warranty expiration date.
- Maintenance plan.
- Maintenance renewal date.
- Service hours allocated.
- Service hours used.
- Service hours remaining.
- Support tickets.
- Documentation.
- Enhancement marketplace.

Default warranty duration: 60 days.

Example maintenance plans:

Standard Care:

- $750 annually.
- Six annual service hours.

Priority Care:

- $1,000 annually.
- Eight annual service hours.

All terms must be configurable.

Support ticket classifications:

- Warranty defect.
- Covered maintenance.
- Billable enhancement.
- Third-party issue.
- Emergency support.
- General inquiry.

Qualifying warranty work must not consume paid maintenance hours.

Track time spent on support work.

Notify internal personnel and customers before warranty expiration and maintenance renewal.

## 26. Industry blueprint library

This is a major scalability and profitability mechanism.

The studio should not rebuild substantially identical applications from scratch.

Establish a reusable architecture consisting of:

### Universal Core

- Authentication.
- Authorization.
- Permissions.
- Audit logging.
- Reporting.
- Notifications.
- File storage.
- Security controls.
- Integration interfaces.
- Common UI components.

### Industry Blueprint

- Industry-specific data models.
- Standard workflows.
- Standard application modules.
- Industry questionnaires.
- Standard requirements.
- Integration adapters.
- Pricing components.
- Engineering prompts.
- Acceptance test cases.
- Documentation templates.

### Customer Configuration

- Customer branding.
- Customer-specific business rules.
- Selected modules.
- Customer-specific integrations.
- Customer-specific enhancements.
- Deployment configuration.

Create a blueprint management system supporting:

- Blueprint creation.
- Versioning.
- Reusable module libraries.
- Compatibility rules.
- Dependencies.
- Validation status.
- Associated projects.
- Deployment history.
- Implementation documentation.
- Upgrade paths.

Example:

The first waste management customer funds development of a reusable waste management solution.

Subsequent waste management customers receive appropriately configured and branded deployments using that validated blueprint.

Do not blindly duplicate customer-specific codebases.

Do not transfer confidential customer information, proprietary customer assets or customer data into another organization's deployment.

Maintain clear distinctions between reusable studio intellectual property and customer-owned assets.

## 27. Automation and workflow engine

Create a configurable automation framework.

Support:

- Event triggers.
- Conditions.
- Actions.
- Dependencies.
- Delayed actions.
- Reminders.
- Escalations.
- Approval requirements.
- Retry behavior.
- Failure reporting.
- Audit history.

Example triggers:

- Lead created.
- Portal invitation accepted.
- Questionnaire published.
- Questionnaire submitted.
- Discovery meeting completed.
- Requirement approved.
- Proposal published.
- Proposal accepted.
- Agreement signed.
- Deposit received.
- Design uploaded.
- Design approved.
- Engineering task completed.
- Customer feedback submitted.
- Enhancement requested.
- Change order approved.
- Testing completed.
- Customer acceptance recorded.
- Production deployment completed.
- Warranty nearing expiration.
- Maintenance renewal approaching.
- Project overdue.

Example actions:

- Create task.
- Generate checklist.
- Notify customer.
- Notify internal personnel.
- Request approval.
- Request payment.
- Generate draft requirements.
- Generate draft proposal.
- Update project milestone.
- Schedule follow-up.
- Unlock dependent work.
- Escalate overdue obligation.

Every active opportunity and project should have a defined next action, responsible party and appropriate due date.

Provide visibility into failed automations.

Do not silently discard failed workflow events.

## 28. Customer portal navigation

Create a clean, simplified customer-facing navigation structure.

Suggested sections:

- Home.
- My Project.
- Business Profile.
- Discovery.
- Proposed Solution.
- Enhancements.
- Design Reviews.
- Application Preview.
- Agreements.
- Billing.
- Messages.
- Documents.
- Support.

The navigation should adapt to the customer's lifecycle stage.

Prospective customers should primarily see onboarding, questionnaires and consultation information.

Active development customers should primarily see project progress, approvals, previews and enhancements.

Post-launch customers should primarily see application access, documentation, support, maintenance and available enhancements.

## 29. User experience and design standards

The application must feel like a mature, premium software platform.

Avoid generic AI-generated application aesthetics.

Avoid:

- Excessive gradients.
- Unnecessary glassmorphism.
- Excessively rounded cards.
- Decorative illustrations without purpose.
- Generic landing-page layouts inside dashboards.
- Inconsistent spacing.
- Excessive visual noise.
- Unnecessary animations.
- Emoji-heavy interfaces.
- Oversized dashboard components.

Prioritize:

- Strong typography.
- Clear information hierarchy.
- Restrained color palettes.
- Consistent spacing.
- Professional iconography.
- High-quality data presentation.
- Thoughtful empty states.
- Clear action states.
- Responsive layouts.
- Accessible contrast.
- Excellent mobile usability.
- Desktop-first operational workspaces.
- Mobile-friendly approval and customer experiences.

The internal platform should feel like a sophisticated command center.

The customer portal should feel welcoming, polished, transparent and reassuring.

The project tracker should be visually distinctive and memorable without becoming gimmicky.

Create a reusable design system with typography, color, spacing, components, status indicators, forms, tables, navigation, dialogs and notification patterns.

Support configurable studio branding and customer-specific branding where appropriate.

## 30. Data architecture

Before implementation, design a coherent relational information architecture.

At minimum, evaluate entities for:

- Users.
- Organizations.
- Organization memberships.
- Contacts.
- Opportunities.
- Projects.
- Project phases.
- Milestones.
- Tasks.
- Task dependencies.
- Questionnaire templates.
- Questionnaire versions.
- Questionnaire assignments.
- Questionnaire responses.
- Meetings.
- Meeting decisions.
- Data sources.
- Integrations.
- Requirements.
- Requirement revisions.
- Pricing components.
- Proposals.
- Proposal revisions.
- Proposal line items.
- Enhancements.
- Enhancement requests.
- Change orders.
- Agreements.
- Creative assets.
- Asset revisions.
- Approvals.
- Engineering prompts.
- Prompt revisions.
- Engineering assignments.
- Test cases.
- Test results.
- Defects.
- Releases.
- Deployments.
- Invoices.
- Payments.
- Applications.
- Warranties.
- Maintenance agreements.
- Service tickets.
- Service time entries.
- Blueprints.
- Blueprint versions.
- Reusable modules.
- Automation rules.
- Workflow events.
- Notifications.
- Activity records.
- Audit records.

Define relationships, ownership boundaries, access policies, lifecycle states, constraints and historical retention requirements.

Avoid unnecessary duplication.

Establish a reliable source of truth for commercial scope, project progress, financial status and customer approvals.

## 31. Roles and permissions

Support configurable roles, initially including:

- Founder / Super Administrator.
- Studio Administrator.
- Sales Representative.
- Project Manager.
- Designer.
- Engineer.
- Quality Assurance.
- Finance.
- Support.
- Contractor.
- Customer Owner.
- Customer Approver.
- Customer Contributor.
- Customer Viewer.

Permissions must be enforced at the server and data layers.

Customer users must only access authorized organization and project records.

Contractors and engineers should only receive the project information necessary for their assigned work.

Financial information and internal margins must be restricted appropriately.

## 32. Development strategy

Do not attempt to implement this entire specification as a collection of disconnected mock screens.

Build a functional application with persistent data, real relationships, working interactions and coherent workflows.

Before implementing:

1. Inspect the existing repository and environment, if one exists.
2. Determine the available technology stack.
3. Identify architectural constraints.
4. Evaluate appropriate database and hosting options.
5. Produce a proposed system architecture.
6. Produce a database relationship model.
7. Produce a security and authorization model.
8. Produce an implementation roadmap.
9. Identify external integrations and dependencies.
10. Identify unresolved decisions and material risks.

Do not silently select expensive infrastructure or services.

Prioritize maintainability, portability, scalability, information integrity and security.

Where architectural decisions materially affect long-term cost, security or portability, present the tradeoffs before committing.

## 33. V1 implementation priorities

V1 must establish a complete, functional customer delivery lifecycle.

Prioritize:

- Authentication and authorization.
- Organization and contact management.
- Sales pipeline.
- Internal command center.
- Customer portal.
- Questionnaire builder.
- Questionnaire publishing and responses.
- Meeting management.
- Data source registry.
- Requirements register.
- Pricing catalog.
- Proposal builder.
- Enhancement catalog.
- Customer enhancement marketplace.
- Enhancement request workflow.
- Change order management.
- Project phase tracking.
- Mandatory completion gates.
- Creative asset approvals.
- Development checklists.
- Prompt generation and export.
- Testing and defect management.
- Sandbox links.
- Customer acceptance.
- Manual financial tracking.
- Agreement management.
- Delivery workflow.
- Warranty tracking.
- Maintenance tracking.
- Basic notifications.
- Audit history.

Use manual verification for external signatures and payments until integrations are properly implemented.

Design future integration points without pretending unavailable integrations are functional.

Future development may include:

- Advanced AI discovery analysis.
- Automatic engineering agent dispatch.
- Integrated electronic signatures.
- Integrated payments.
- Accounting synchronization.
- Advanced profitability forecasting.
- Automated blueprint deployment.
- Automated testing integrations.
- Advanced workflow configuration.

## 34. Demonstration environment

Create a realistic demonstration organization for a fictional waste management company.

Populate it with synthetic example data demonstrating:

- Sales opportunity.
- Completed discovery questionnaire.
- Discovery meeting.
- Identified operational problems.
- Existing data sources.
- Approved requirements.
- $7,500 example project.
- Branding assets.
- Design approvals.
- Development checklist.
- Project tracker.
- Available enhancements.
- Enhancement request.
- Change order.
- Sandbox preview.
- Testing checklist.
- Example invoices.
- Warranty and maintenance records.

Provide demonstration states for different lifecycle phases.

Clearly identify demonstration data.

Do not represent fictional payments, integrations or approvals as real transactions.

## 35. Definition of done

A feature is not complete simply because its interface exists.

A feature is complete when:

- Its underlying data persists.
- Its relationships are correctly established.
- Its permissions are enforced.
- Its interactions function.
- Its validation works.
- Its error states are handled.
- Its workflow effects are correct.
- Its audit records are maintained where required.
- Its responsive layouts are verified.
- Its relevant tests pass.
- Its implementation is documented.

Do not create decorative buttons that perform no action.

Do not use placeholder functionality without clearly identifying it.

Do not claim that testing has passed unless it has actually been executed.

## 36. Required initial response and execution

Begin by evaluating this specification as a complete business operating system.

Identify:

- Architectural strengths.
- Potential architectural weaknesses.
- Missing dependencies.
- Security risks.
- Information integrity risks.
- Commercial workflow risks.
- Opportunities to simplify implementation without sacrificing capability.

Then provide:

1. Recommended architecture.
2. Technology stack recommendation and justification.
3. Database architecture.
4. Authorization model.
5. Application route and page inventory.
6. Module dependency map.
7. Project lifecycle state machine.
8. Automation architecture.
9. Implementation phases.
10. Acceptance criteria for each implementation phase.

Establish this specification as the authoritative product requirements document within the project repository.

Create a persistent implementation checklist and decision log.

After the architectural foundation is established, proceed with implementation in dependency order.

Work incrementally, verify each completed module, maintain documentation and report blockers transparently.

Do not unnecessarily stop for routine decisions. Exercise reasonable engineering judgment within the approved scope.

Request founder approval for consequential architectural, commercial, security, infrastructure or scope decisions.

The objective is not to create an impressive-looking prototype.

The objective is to build the operational machinery of a real software development company capable of consistently acquiring customers, discovering business problems, developing solutions, generating revenue, delivering reliable software and maintaining long-term customer relationships.

Build Studio OS as though it will eventually support a professional software company with multiple employees, hundreds of customers and thousands of active projects.

**Every requirement has an origin. Every task has an owner. Every approval has a record. Every project has a next action.**

Initial execution instructions
Treat this entire specification as the authoritative product vision. Preserve it in the repository as `docs/MASTER_SPECIFICATION.md`.
Do not attempt to build all 36 sections in a single implementation pass.
First:

1. Evaluate the complete specification and identify any architectural concerns, missing requirements or opportunities for improvement.
2. Recommend a technology stack that prioritizes scalability, information integrity, security, affordability and portability.
3. Establish the database architecture and module relationships.
4. Create a comprehensive, persistent implementation checklist with unique task identifiers, dependencies and acceptance criteria.
5. Establish a decision log to preserve approved architectural and commercial decisions across future sessions.
6. Present your proposed implementation strategy for founder approval.

Once approved, begin implementing the application in logical, dependency-driven phases.
I am a highly visual founder. I want to be able to review the rendered application throughout development, provide creative feedback and interact with functional previews. Establish a preview environment early rather than waiting until the backend is complete.
Do not sacrifice visual sophistication for functionality, or functionality for visual sophistication.
The long-term specification must remain intact even when individual features are deferred to later implementation phases.
Do not provision paid infrastructure or commit to consequential architectural decisions without my approval.
For your initial response, focus on architecture, implementation strategy and any recommendations you have for improving this product. Do not begin writing application code until I approve the proposed foundation.
