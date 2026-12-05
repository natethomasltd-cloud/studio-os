-- DEV AND STAGING ONLY. Synthetic users and demo organizations. Never load into production.
insert into auth.users (id, email) values ('00000000-0000-4000-8000-000000000001', 'founder@studio.test') on conflict do nothing;
insert into profiles (id, email, display_name) values ('00000000-0000-4000-8000-000000000001', 'founder@studio.test', 'Founder (dev)') on conflict do nothing;
insert into auth.users (id, email) values ('00000000-0000-4000-8000-000000000002', 'admin@studio.test') on conflict do nothing;
insert into profiles (id, email, display_name) values ('00000000-0000-4000-8000-000000000002', 'admin@studio.test', 'Studio Admin (dev)') on conflict do nothing;
insert into auth.users (id, email) values ('00000000-0000-4000-8000-000000000003', 'contractor@studio.test') on conflict do nothing;
insert into profiles (id, email, display_name) values ('00000000-0000-4000-8000-000000000003', 'contractor@studio.test', 'Contractor (dev)') on conflict do nothing;
insert into auth.users (id, email) values ('00000000-0000-4000-8000-000000000004', 'owner@ridgeline.test') on conflict do nothing;
insert into profiles (id, email, display_name) values ('00000000-0000-4000-8000-000000000004', 'owner@ridgeline.test', 'Ridgeline Owner (demo)') on conflict do nothing;
insert into auth.users (id, email) values ('00000000-0000-4000-8000-000000000005', 'owner@otherco.test') on conflict do nothing;
insert into profiles (id, email, display_name) values ('00000000-0000-4000-8000-000000000005', 'owner@otherco.test', 'Other Co Owner (demo)') on conflict do nothing;
insert into studio_members (user_id, role) values ('00000000-0000-4000-8000-000000000001', 'founder'), ('00000000-0000-4000-8000-000000000002', 'studio_admin'), ('00000000-0000-4000-8000-000000000003', 'contractor') on conflict do nothing;
update studio_settings set studio_name = 'Studio OS (dev)';
insert into organizations (id, name, industry, is_demo) values ('00000000-0000-4000-8000-0000000000a1', 'Ridgeline Waste (demo)', 'Waste management', true), ('00000000-0000-4000-8000-0000000000a2', 'Other Co (demo)', 'Construction', true) on conflict do nothing;
insert into organization_members (organization_id, user_id, role) values ('00000000-0000-4000-8000-0000000000a1', '00000000-0000-4000-8000-000000000004', 'customer_owner'), ('00000000-0000-4000-8000-0000000000a2', '00000000-0000-4000-8000-000000000005', 'customer_owner') on conflict do nothing;
insert into workspaces (id, kind, organization_id, key, name, is_demo) values ('00000000-0000-4000-8000-0000000000b1', 'engagement', '00000000-0000-4000-8000-0000000000a1', 'RIDGE', 'Ridgeline dispatch board (demo)', true), ('00000000-0000-4000-8000-0000000000b2', 'engagement', '00000000-0000-4000-8000-0000000000a2', 'OTHER', 'Other Co field app (demo)', true) on conflict do nothing;
insert into workspace_members (workspace_id, user_id) values ('00000000-0000-4000-8000-0000000000b1', '00000000-0000-4000-8000-000000000003') on conflict do nothing;
insert into requirements (workspace_id, ref, title, visibility) values ('00000000-0000-4000-8000-0000000000b1', 'RQ-001', 'Dispatchers see every route on one screen (demo)', 'published'), ('00000000-0000-4000-8000-0000000000b1', 'RQ-002', 'Internal note: margin target 55% (demo)', 'internal'), ('00000000-0000-4000-8000-0000000000b2', 'RQ-001', 'Crew clock-in from the field (demo)', 'published') on conflict do nothing;
insert into tasks (workspace_id, ref, title, visibility) values ('00000000-0000-4000-8000-0000000000b1', 'T-001', 'Route board layout (demo)', 'published'), ('00000000-0000-4000-8000-0000000000b1', 'T-002', 'Internal: pricing review (demo)', 'internal'), ('00000000-0000-4000-8000-0000000000b2', 'T-001', 'Clock-in screen (demo)', 'published') on conflict do nothing;
-- Studio OS product workspace, backlog, S1 plan, agents, templates and knowledge. Generated; do not edit.
insert into workspaces (kind, key, name, description) values ('product', 'SOS', 'Studio OS', 'The studio operating system. Its own first internal product.') on conflict (key) do nothing;
create temporary table _ws as select id from workspaces where key = 'SOS';
insert into releases (workspace_id, version, name) select id, '0.1.0', 'S1 Self-hosting' from _ws on conflict do nothing;
insert into releases (workspace_id, version, name) select id, '0.2.0', 'R1 Win' from _ws on conflict do nothing;
insert into releases (workspace_id, version, name) select id, '0.3.0', 'R2 Sell' from _ws on conflict do nothing;
insert into releases (workspace_id, version, name) select id, '0.4.0', 'R3 Build' from _ws on conflict do nothing;
insert into releases (workspace_id, version, name) select id, '1.0.0', 'R4 Keep: first operational release' from _ws on conflict do nothing;
insert into releases (workspace_id, version, name) select id, 'later', 'Later' from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.001', 'Design and build a comprehensive software development operating system, temporarily named Studio OS', 'docs/MASTER_SPECIFICATION.md', 7, 'SPEC-1', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.002', 'Custom business applications priced generally between $5,000 and $10,000+, depending on scope', 'docs/MASTER_SPECIFICATION.md', 13, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.003', 'Annual maintenance agreements generally priced between $750 and $1,000', 'docs/MASTER_SPECIFICATION.md', 14, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.004', 'A limited 60-day post-launch warranty', 'docs/MASTER_SPECIFICATION.md', 15, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.005', 'Additional revenue through optional modules, integrations, enhancements and change orders', 'docs/MASTER_SPECIFICATION.md', 16, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.006', 'Reusable industry-specific application blueprints', 'docs/MASTER_SPECIFICATION.md', 17, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.007', 'AI-assisted software development using tools such as Claude Code, Codex and Base44', 'docs/MASTER_SPECIFICATION.md', 18, 'SPEC-1', 'The company''s commercial model consists of', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.008', 'The long-term objective is to generate sufficient cash flow to finance employees, shared engineering resources and the development of Vigilem Systems, a separate public safety software ecosystem', 'docs/MASTER_SPECIFICATION.md', 20, 'SPEC-1', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-1.009', 'Studio OS must make that possible', 'docs/MASTER_SPECIFICATION.md', 24, 'SPEC-1', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.001', 'Domino''s Pizza Tracker for customer-facing project visibility', 'docs/MASTER_SPECIFICATION.md', 34, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.002', 'Planning Center for cohesive modular organization', 'docs/MASTER_SPECIFICATION.md', 35, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.003', 'Linear for engineering workflow management', 'docs/MASTER_SPECIFICATION.md', 36, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.004', 'HubSpot for sales pipeline management', 'docs/MASTER_SPECIFICATION.md', 37, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.005', 'A premium creative agency client portal', 'docs/MASTER_SPECIFICATION.md', 38, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.006', 'A configurable software enhancement marketplace', 'docs/MASTER_SPECIFICATION.md', 39, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.007', 'An AI-assisted engineering command center', 'docs/MASTER_SPECIFICATION.md', 40, 'SPEC-2', 'Think of the following concepts combined', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.008', 'Every requirement has an origin. Every task has an owner. Every approval has a record. Every project has a next action', 'docs/MASTER_SPECIFICATION.md', 44, 'SPEC-2', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.009', 'The system must proactively identify incomplete tasks, missing information, overdue obligations, unresolved dependencies and outstanding approvals', 'docs/MASTER_SPECIFICATION.md', 46, 'SPEC-2', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-2.010', 'The founder should never have to rely on memory to ensure a project progresses correctly', 'docs/MASTER_SPECIFICATION.md', 48, 'SPEC-2', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.001', 'Modular, extensible architecture', 'docs/MASTER_SPECIFICATION.md', 56, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.002', 'Reusable components and services', 'docs/MASTER_SPECIFICATION.md', 57, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.003', 'Support for multiple employees, contractors and AI engineering agents', 'docs/MASTER_SPECIFICATION.md', 58, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.004', 'Support for hundreds or thousands of customer organizations', 'docs/MASTER_SPECIFICATION.md', 59, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.005', 'Support for multiple projects per organization', 'docs/MASTER_SPECIFICATION.md', 60, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.006', 'Configurable workflows rather than hardcoded processes', 'docs/MASTER_SPECIFICATION.md', 61, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.007', 'Versioned industry blueprints', 'docs/MASTER_SPECIFICATION.md', 62, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.008', 'Extensible integration architecture', 'docs/MASTER_SPECIFICATION.md', 63, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.009', 'Ability to replace individual services without rebuilding the entire application', 'docs/MASTER_SPECIFICATION.md', 64, 'SPEC-3', 'Scalability', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.010', 'Establish authoritative sources of truth for every record', 'docs/MASTER_SPECIFICATION.md', 68, 'SPEC-3', 'Information integrity', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.011', 'Avoid duplicating information across modules', 'docs/MASTER_SPECIFICATION.md', 69, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.012', 'Use relational integrity and appropriate database constraints', 'docs/MASTER_SPECIFICATION.md', 70, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.013', 'Maintain immutable historical records of approvals and signed agreements', 'docs/MASTER_SPECIFICATION.md', 71, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.014', 'Preserve historical pricing and scope revisions', 'docs/MASTER_SPECIFICATION.md', 72, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.015', 'Maintain traceability from discovery through implementation and acceptance', 'docs/MASTER_SPECIFICATION.md', 73, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.016', 'Prevent unauthorized or accidental scope changes', 'docs/MASTER_SPECIFICATION.md', 74, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.017', 'Use transactional operations for consequential multi-record updates', 'docs/MASTER_SPECIFICATION.md', 75, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.018', 'Ensure automated events are idempotent and cannot create duplicate invoices, requirements or tasks', 'docs/MASTER_SPECIFICATION.md', 76, 'SPEC-3', 'Information integrity', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.019', 'Maintain complete activity and audit histories', 'docs/MASTER_SPECIFICATION.md', 77, 'SPEC-3', 'Information integrity', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.020', 'Strong authentication', 'docs/MASTER_SPECIFICATION.md', 81, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.021', 'Server-enforced role-based access control', 'docs/MASTER_SPECIFICATION.md', 82, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.022', 'Strict customer organization data isolation', 'docs/MASTER_SPECIFICATION.md', 83, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.023', 'Least-privilege access', 'docs/MASTER_SPECIFICATION.md', 84, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.024', 'Secure file storage', 'docs/MASTER_SPECIFICATION.md', 85, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.025', 'Encryption in transit and at rest where supported', 'docs/MASTER_SPECIFICATION.md', 86, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.026', 'Dedicated secrets management', 'docs/MASTER_SPECIFICATION.md', 87, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.027', 'Secure session management', 'docs/MASTER_SPECIFICATION.md', 88, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.028', 'Input validation and protection against common web vulnerabilities', 'docs/MASTER_SPECIFICATION.md', 89, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.029', 'Appropriate rate limiting', 'docs/MASTER_SPECIFICATION.md', 90, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.030', 'Backup and recovery procedures', 'docs/MASTER_SPECIFICATION.md', 91, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.031', 'Secure customer invitations', 'docs/MASTER_SPECIFICATION.md', 92, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.032', 'Multi-factor authentication support', 'docs/MASTER_SPECIFICATION.md', 93, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.033', 'Auditable administrative actions', 'docs/MASTER_SPECIFICATION.md', 94, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.034', 'No exposure of internal commercial or engineering information to customers', 'docs/MASTER_SPECIFICATION.md', 95, 'SPEC-3', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.035', 'Never rely solely on frontend visibility restrictions for authorization', 'docs/MASTER_SPECIFICATION.md', 97, 'SPEC-3', 'Security', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-3.036', 'Do not use real customer data in development or demonstration environments', 'docs/MASTER_SPECIFICATION.md', 99, 'SPEC-3', 'Security', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-4.001', 'Build two distinct but interconnected application experiences', 'docs/MASTER_SPECIFICATION.md', 103, 'SPEC-4', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-4.002', 'Both experiences must operate from the same authoritative underlying data architecture', 'docs/MASTER_SPECIFICATION.md', 113, 'SPEC-4', 'B. Client Experience Portal', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-4.003', 'Changes made internally should automatically appear in the appropriate customer-facing views when published or otherwise authorized', 'docs/MASTER_SPECIFICATION.md', 115, 'SPEC-4', 'B. Client Experience Portal', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-4.004', 'Customers must never have access to internal margins, engineering prompts, private sales notes, employee information, security credentials or confidential information belonging to other organizations', 'docs/MASTER_SPECIFICATION.md', 117, 'SPEC-4', 'B. Client Experience Portal', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.001', 'Command Center', 'docs/MASTER_SPECIFICATION.md', 123, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.002', 'Sales Pipeline', 'docs/MASTER_SPECIFICATION.md', 124, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.003', 'Organizations', 'docs/MASTER_SPECIFICATION.md', 125, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.004', 'Projects', 'docs/MASTER_SPECIFICATION.md', 126, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.005', 'Discovery Studio', 'docs/MASTER_SPECIFICATION.md', 127, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.006', 'Requirements', 'docs/MASTER_SPECIFICATION.md', 128, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.007', 'Proposal Studio', 'docs/MASTER_SPECIFICATION.md', 129, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.008', 'Enhancement Catalog', 'docs/MASTER_SPECIFICATION.md', 130, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.009', 'Creative Studio', 'docs/MASTER_SPECIFICATION.md', 131, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.010', 'Build Studio', 'docs/MASTER_SPECIFICATION.md', 132, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.011', 'Quality Assurance', 'docs/MASTER_SPECIFICATION.md', 133, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.012', 'Delivery', 'docs/MASTER_SPECIFICATION.md', 134, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.013', 'Blueprint Library', 'docs/MASTER_SPECIFICATION.md', 135, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.014', 'Finance', 'docs/MASTER_SPECIFICATION.md', 136, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.015', 'Service Desk', 'docs/MASTER_SPECIFICATION.md', 137, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.016', 'Calendar', 'docs/MASTER_SPECIFICATION.md', 138, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.017', 'Automation', 'docs/MASTER_SPECIFICATION.md', 139, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.018', 'Administration', 'docs/MASTER_SPECIFICATION.md', 140, 'SPEC-5', 'Establish the following primary internal navigation structure', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-5.019', 'Organize the interface intelligently. Avoid overwhelming the user with unnecessary top-level navigation', 'docs/MASTER_SPECIFICATION.md', 142, 'SPEC-5', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.001', 'Create a highly polished operational dashboard that immediately communicates the state of the company', 'docs/MASTER_SPECIFICATION.md', 148, 'SPEC-6', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.002', 'Total sales pipeline value', 'docs/MASTER_SPECIFICATION.md', 152, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.003', 'Weighted pipeline value', 'docs/MASTER_SPECIFICATION.md', 153, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.004', 'Active leads', 'docs/MASTER_SPECIFICATION.md', 154, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.005', 'Active customers', 'docs/MASTER_SPECIFICATION.md', 155, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.006', 'Contracted project revenue', 'docs/MASTER_SPECIFICATION.md', 156, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.007', 'Outstanding deposits', 'docs/MASTER_SPECIFICATION.md', 157, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.008', 'Outstanding invoices', 'docs/MASTER_SPECIFICATION.md', 158, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.009', 'Annual maintenance revenue', 'docs/MASTER_SPECIFICATION.md', 159, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.010', 'Active development projects', 'docs/MASTER_SPECIFICATION.md', 160, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.011', 'Upcoming meetings', 'docs/MASTER_SPECIFICATION.md', 161, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.012', 'Upcoming deadlines', 'docs/MASTER_SPECIFICATION.md', 162, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.013', 'Projects awaiting customer action', 'docs/MASTER_SPECIFICATION.md', 163, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.014', 'Projects awaiting internal action', 'docs/MASTER_SPECIFICATION.md', 164, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.015', 'Projects with unresolved dependencies', 'docs/MASTER_SPECIFICATION.md', 165, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.016', 'Overdue tasks', 'docs/MASTER_SPECIFICATION.md', 166, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.017', 'Pending approvals', 'docs/MASTER_SPECIFICATION.md', 167, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.018', 'Warranty expirations', 'docs/MASTER_SPECIFICATION.md', 168, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.019', 'Maintenance renewals', 'docs/MASTER_SPECIFICATION.md', 169, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.020', 'Project profitability indicators', 'docs/MASTER_SPECIFICATION.md', 170, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.021', 'Recent activity', 'docs/MASTER_SPECIFICATION.md', 171, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.022', 'Upcoming delivery commitments', 'docs/MASTER_SPECIFICATION.md', 172, 'SPEC-6', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.023', 'Include a prioritized Requires Your Attention section', 'docs/MASTER_SPECIFICATION.md', 174, 'SPEC-6', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.024', 'This section should aggregate actionable items from across the platform and allow the founder to navigate directly to the relevant record', 'docs/MASTER_SPECIFICATION.md', 176, 'SPEC-6', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.025', 'Description', 'docs/MASTER_SPECIFICATION.md', 180, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.026', 'Associated customer or project', 'docs/MASTER_SPECIFICATION.md', 181, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.027', 'Responsible party', 'docs/MASTER_SPECIFICATION.md', 182, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.028', 'Priority', 'docs/MASTER_SPECIFICATION.md', 183, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.029', 'Due date', 'docs/MASTER_SPECIFICATION.md', 184, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.030', 'Current status', 'docs/MASTER_SPECIFICATION.md', 185, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.031', 'Recommended next action', 'docs/MASTER_SPECIFICATION.md', 186, 'SPEC-6', 'Every actionable item should have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.032', 'What needs my attention?', 'docs/MASTER_SPECIFICATION.md', 190, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.033', 'Where is every project?', 'docs/MASTER_SPECIFICATION.md', 191, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.034', 'What is preventing progress?', 'docs/MASTER_SPECIFICATION.md', 192, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.035', 'What money is outstanding?', 'docs/MASTER_SPECIFICATION.md', 193, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.036', 'What obligations are approaching?', 'docs/MASTER_SPECIFICATION.md', 194, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-6.037', 'What should I do next?', 'docs/MASTER_SPECIFICATION.md', 195, 'SPEC-6', 'The dashboard should answer', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.001', 'Build a configurable visual sales pipeline with drag-and-drop functionality where appropriate', 'docs/MASTER_SPECIFICATION.md', 199, 'SPEC-7', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.002', 'Identified lead', 'docs/MASTER_SPECIFICATION.md', 203, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.003', 'Initial contact', 'docs/MASTER_SPECIFICATION.md', 204, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.004', 'Qualified', 'docs/MASTER_SPECIFICATION.md', 205, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.005', 'Discovery invitation sent', 'docs/MASTER_SPECIFICATION.md', 206, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.006', 'Discovery questionnaire pending', 'docs/MASTER_SPECIFICATION.md', 207, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.007', 'Discovery questionnaire completed', 'docs/MASTER_SPECIFICATION.md', 208, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.008', 'Discovery meeting scheduled', 'docs/MASTER_SPECIFICATION.md', 209, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.009', 'Solution planning', 'docs/MASTER_SPECIFICATION.md', 210, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.010', 'Proposal preparation', 'docs/MASTER_SPECIFICATION.md', 211, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.011', 'Proposal submitted', 'docs/MASTER_SPECIFICATION.md', 212, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.012', 'Negotiation', 'docs/MASTER_SPECIFICATION.md', 213, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.013', 'Contracted', 'docs/MASTER_SPECIFICATION.md', 214, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.014', 'Closed won', 'docs/MASTER_SPECIFICATION.md', 215, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.015', 'Closed lost', 'docs/MASTER_SPECIFICATION.md', 216, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.016', 'On hold', 'docs/MASTER_SPECIFICATION.md', 217, 'SPEC-7', 'Default stages', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.017', 'Organization', 'docs/MASTER_SPECIFICATION.md', 221, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.018', 'Industry', 'docs/MASTER_SPECIFICATION.md', 222, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.019', 'Primary contact', 'docs/MASTER_SPECIFICATION.md', 223, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.020', 'Additional contacts', 'docs/MASTER_SPECIFICATION.md', 224, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.021', 'Lead source', 'docs/MASTER_SPECIFICATION.md', 225, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.022', 'Estimated project value', 'docs/MASTER_SPECIFICATION.md', 226, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.023', 'Probability of conversion', 'docs/MASTER_SPECIFICATION.md', 227, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.024', 'Expected closing date', 'docs/MASTER_SPECIFICATION.md', 228, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.025', 'Identified business problems', 'docs/MASTER_SPECIFICATION.md', 229, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.026', 'Existing software', 'docs/MASTER_SPECIFICATION.md', 230, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.027', 'Sales notes', 'docs/MASTER_SPECIFICATION.md', 231, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.028', 'Communication history', 'docs/MASTER_SPECIFICATION.md', 232, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.029', 'Meeting history', 'docs/MASTER_SPECIFICATION.md', 233, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.030', 'Follow-up schedule', 'docs/MASTER_SPECIFICATION.md', 234, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.031', 'Next action', 'docs/MASTER_SPECIFICATION.md', 235, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.032', 'Assigned personnel', 'docs/MASTER_SPECIFICATION.md', 236, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.033', 'Potential enhancements', 'docs/MASTER_SPECIFICATION.md', 237, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.034', 'Associated documents', 'docs/MASTER_SPECIFICATION.md', 238, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.035', 'Customer portal invitation status', 'docs/MASTER_SPECIFICATION.md', 239, 'SPEC-7', 'Every opportunity must include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.036', 'Moving a lead between stages must trigger appropriate workflow actions and validation', 'docs/MASTER_SPECIFICATION.md', 241, 'SPEC-7', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.037', 'Converting an opportunity into a contracted project must preserve its entire discovery history', 'docs/MASTER_SPECIFICATION.md', 243, 'SPEC-7', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-7.038', 'Do not require information to be entered twice', 'docs/MASTER_SPECIFICATION.md', 245, 'SPEC-7', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.001', 'Every customer organization should have a persistent master record', 'docs/MASTER_SPECIFICATION.md', 249, 'SPEC-8', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.002', 'Allow customers to maintain their own business profile through their portal', 'docs/MASTER_SPECIFICATION.md', 251, 'SPEC-8', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.003', 'Legal business name', 'docs/MASTER_SPECIFICATION.md', 255, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.004', 'DBA', 'docs/MASTER_SPECIFICATION.md', 256, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.005', 'Industry', 'docs/MASTER_SPECIFICATION.md', 257, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.006', 'Website', 'docs/MASTER_SPECIFICATION.md', 258, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.007', 'Business addresses', 'docs/MASTER_SPECIFICATION.md', 259, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.008', 'Locations', 'docs/MASTER_SPECIFICATION.md', 260, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.009', 'Employee count', 'docs/MASTER_SPECIFICATION.md', 261, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.010', 'Business description', 'docs/MASTER_SPECIFICATION.md', 262, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.011', 'Primary contact', 'docs/MASTER_SPECIFICATION.md', 263, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.012', 'Billing contact', 'docs/MASTER_SPECIFICATION.md', 264, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.013', 'Technical contact', 'docs/MASTER_SPECIFICATION.md', 265, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.014', 'Authorized decision-makers', 'docs/MASTER_SPECIFICATION.md', 266, 'SPEC-8', 'Include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.015', 'Authorized approvers', 'docs/MASTER_SPECIFICATION.md', 267, 'SPEC-8', 'Include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.016', 'Communication preferences', 'docs/MASTER_SPECIFICATION.md', 268, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.017', 'Business hours', 'docs/MASTER_SPECIFICATION.md', 269, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.018', 'Branding assets', 'docs/MASTER_SPECIFICATION.md', 270, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.019', 'Existing software platforms', 'docs/MASTER_SPECIFICATION.md', 271, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.020', 'Associated projects', 'docs/MASTER_SPECIFICATION.md', 272, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.021', 'Associated applications', 'docs/MASTER_SPECIFICATION.md', 273, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.022', 'Agreements', 'docs/MASTER_SPECIFICATION.md', 274, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.023', 'Invoices', 'docs/MASTER_SPECIFICATION.md', 275, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.024', 'Maintenance agreements', 'docs/MASTER_SPECIFICATION.md', 276, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.025', 'Support history', 'docs/MASTER_SPECIFICATION.md', 277, 'SPEC-8', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-8.026', 'Support multiple projects and applications under a single organization', 'docs/MASTER_SPECIFICATION.md', 279, 'SPEC-8', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.001', 'Build a comprehensive questionnaire creation, publishing and analysis system', 'docs/MASTER_SPECIFICATION.md', 283, 'SPEC-9', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.002', 'Short text', 'docs/MASTER_SPECIFICATION.md', 289, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.003', 'Long text', 'docs/MASTER_SPECIFICATION.md', 290, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.004', 'Multiple choice', 'docs/MASTER_SPECIFICATION.md', 291, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.005', 'Multiple selection', 'docs/MASTER_SPECIFICATION.md', 292, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.006', 'Dropdowns', 'docs/MASTER_SPECIFICATION.md', 293, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.007', 'Numerical values', 'docs/MASTER_SPECIFICATION.md', 294, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.008', 'Currency', 'docs/MASTER_SPECIFICATION.md', 295, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.009', 'Dates', 'docs/MASTER_SPECIFICATION.md', 296, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.010', 'File uploads', 'docs/MASTER_SPECIFICATION.md', 297, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.011', 'URLs', 'docs/MASTER_SPECIFICATION.md', 298, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.012', 'Repeating field groups', 'docs/MASTER_SPECIFICATION.md', 299, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.013', 'Conditional questions', 'docs/MASTER_SPECIFICATION.md', 300, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.014', 'Required and optional questions', 'docs/MASTER_SPECIFICATION.md', 301, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.015', 'Section headings', 'docs/MASTER_SPECIFICATION.md', 302, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.016', 'Instructions', 'docs/MASTER_SPECIFICATION.md', 303, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.017', 'Save and resume', 'docs/MASTER_SPECIFICATION.md', 304, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.018', 'Progress tracking', 'docs/MASTER_SPECIFICATION.md', 305, 'SPEC-9', 'Questionnaire builder / Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.019', 'Created', 'docs/MASTER_SPECIFICATION.md', 309, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.020', 'Duplicated', 'docs/MASTER_SPECIFICATION.md', 310, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.021', 'Versioned', 'docs/MASTER_SPECIFICATION.md', 311, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.022', 'Saved as templates', 'docs/MASTER_SPECIFICATION.md', 312, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.023', 'Assigned to industries', 'docs/MASTER_SPECIFICATION.md', 313, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.024', 'Customized for individual customers', 'docs/MASTER_SPECIFICATION.md', 314, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.025', 'Published to customer portals', 'docs/MASTER_SPECIFICATION.md', 315, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.026', 'Unpublished when appropriate', 'docs/MASTER_SPECIFICATION.md', 316, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.027', 'Reviewed internally', 'docs/MASTER_SPECIFICATION.md', 317, 'SPEC-9', 'Questionnaire builder / Allow questionnaires to be', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.028', 'Published questionnaires must retain their version history', 'docs/MASTER_SPECIFICATION.md', 319, 'SPEC-9', 'Questionnaire builder', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.029', 'Customer responses must remain associated with the exact questionnaire version they completed', 'docs/MASTER_SPECIFICATION.md', 321, 'SPEC-9', 'Questionnaire builder', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.030', 'Universal business discovery', 'docs/MASTER_SPECIFICATION.md', 327, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.031', 'Waste management', 'docs/MASTER_SPECIFICATION.md', 328, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.032', 'Construction', 'docs/MASTER_SPECIFICATION.md', 329, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.033', 'Landscaping', 'docs/MASTER_SPECIFICATION.md', 330, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.034', 'Restaurants', 'docs/MASTER_SPECIFICATION.md', 331, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.035', 'Property management', 'docs/MASTER_SPECIFICATION.md', 332, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.036', 'Professional services', 'docs/MASTER_SPECIFICATION.md', 333, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.037', 'Small manufacturing', 'docs/MASTER_SPECIFICATION.md', 334, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.038', 'Data source assessment', 'docs/MASTER_SPECIFICATION.md', 335, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.039', 'Integration assessment', 'docs/MASTER_SPECIFICATION.md', 336, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.040', 'Branding and visual preferences', 'docs/MASTER_SPECIFICATION.md', 337, 'SPEC-9', 'Questionnaire template library / Create initial templates for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.041', 'Current business operations', 'docs/MASTER_SPECIFICATION.md', 343, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.042', 'Existing workflows', 'docs/MASTER_SPECIFICATION.md', 344, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.043', 'What currently works well', 'docs/MASTER_SPECIFICATION.md', 345, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.044', 'What does not work well', 'docs/MASTER_SPECIFICATION.md', 346, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.045', 'Repetitive administrative tasks', 'docs/MASTER_SPECIFICATION.md', 347, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.046', 'Operational bottlenecks', 'docs/MASTER_SPECIFICATION.md', 348, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.047', 'Existing software', 'docs/MASTER_SPECIFICATION.md', 349, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.048', 'Software subscription costs', 'docs/MASTER_SPECIFICATION.md', 350, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.049', 'Manual data entry', 'docs/MASTER_SPECIFICATION.md', 351, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.050', 'Duplicate information', 'docs/MASTER_SPECIFICATION.md', 352, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.051', 'Data sources', 'docs/MASTER_SPECIFICATION.md', 353, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.052', 'Available integrations', 'docs/MASTER_SPECIFICATION.md', 354, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.053', 'Reporting requirements', 'docs/MASTER_SPECIFICATION.md', 355, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.054', 'Desired automation', 'docs/MASTER_SPECIFICATION.md', 356, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.055', 'User roles', 'docs/MASTER_SPECIFICATION.md', 357, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.056', 'Access requirements', 'docs/MASTER_SPECIFICATION.md', 358, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.057', 'Desktop, mobile and tablet usage', 'docs/MASTER_SPECIFICATION.md', 359, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.058', 'Field operations', 'docs/MASTER_SPECIFICATION.md', 360, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.059', 'Security requirements', 'docs/MASTER_SPECIFICATION.md', 361, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.060', 'Business objectives', 'docs/MASTER_SPECIFICATION.md', 362, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.061', 'Budget expectations', 'docs/MASTER_SPECIFICATION.md', 363, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.062', 'Desired implementation timeline', 'docs/MASTER_SPECIFICATION.md', 364, 'SPEC-9', 'Discovery categories / Questionnaires should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.063', 'Design an AI-assisted analysis framework that can transform submitted questionnaire responses into a structured internal discovery brief', 'docs/MASTER_SPECIFICATION.md', 368, 'SPEC-9', 'Discovery intelligence', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.064', 'Business problems', 'docs/MASTER_SPECIFICATION.md', 372, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.065', 'Existing strengths', 'docs/MASTER_SPECIFICATION.md', 373, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.066', 'Workflow inefficiencies', 'docs/MASTER_SPECIFICATION.md', 374, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.067', 'Missing information', 'docs/MASTER_SPECIFICATION.md', 375, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.068', 'Follow-up questions', 'docs/MASTER_SPECIFICATION.md', 376, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.069', 'Potential integrations', 'docs/MASTER_SPECIFICATION.md', 377, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.070', 'Automation opportunities', 'docs/MASTER_SPECIFICATION.md', 378, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.071', 'Recommended application modules', 'docs/MASTER_SPECIFICATION.md', 379, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.072', 'Potential enhancements', 'docs/MASTER_SPECIFICATION.md', 380, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.073', 'Technical risks', 'docs/MASTER_SPECIFICATION.md', 381, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.074', 'Commercial opportunities', 'docs/MASTER_SPECIFICATION.md', 382, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.075', 'Preliminary solution architecture', 'docs/MASTER_SPECIFICATION.md', 383, 'SPEC-9', 'Discovery intelligence / The brief should identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-9.076', 'AI-generated findings must remain drafts until reviewed by authorized studio personnel', 'docs/MASTER_SPECIFICATION.md', 385, 'SPEC-9', 'Discovery intelligence', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.001', 'Create a dedicated meeting management system associated with organizations, opportunities and projects', 'docs/MASTER_SPECIFICATION.md', 389, 'SPEC-10', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.002', 'Meeting scheduling', 'docs/MASTER_SPECIFICATION.md', 393, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.003', 'Meeting purpose', 'docs/MASTER_SPECIFICATION.md', 394, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.004', 'Participants', 'docs/MASTER_SPECIFICATION.md', 395, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.005', 'Agenda', 'docs/MASTER_SPECIFICATION.md', 396, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.006', 'Discovery brief', 'docs/MASTER_SPECIFICATION.md', 397, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.007', 'Questions requiring clarification', 'docs/MASTER_SPECIFICATION.md', 398, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.008', 'Meeting notes', 'docs/MASTER_SPECIFICATION.md', 399, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.009', 'Decisions', 'docs/MASTER_SPECIFICATION.md', 400, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.010', 'Action items', 'docs/MASTER_SPECIFICATION.md', 401, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.011', 'Follow-up tasks', 'docs/MASTER_SPECIFICATION.md', 402, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.012', 'Customer commitments', 'docs/MASTER_SPECIFICATION.md', 403, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.013', 'Internal commitments', 'docs/MASTER_SPECIFICATION.md', 404, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.014', 'Associated requirements', 'docs/MASTER_SPECIFICATION.md', 405, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.015', 'Associated enhancement requests', 'docs/MASTER_SPECIFICATION.md', 406, 'SPEC-10', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.016', 'Allow meeting summaries to be selectively published to customers', 'docs/MASTER_SPECIFICATION.md', 408, 'SPEC-10', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-10.017', 'Provide a structured workflow for converting meeting findings into requirements, tasks and commercial opportunities', 'docs/MASTER_SPECIFICATION.md', 410, 'SPEC-10', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.001', 'Create a dedicated data source registry for each project', 'docs/MASTER_SPECIFICATION.md', 414, 'SPEC-11', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.002', 'Source name', 'docs/MASTER_SPECIFICATION.md', 418, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.003', 'Provider', 'docs/MASTER_SPECIFICATION.md', 419, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.004', 'Business purpose', 'docs/MASTER_SPECIFICATION.md', 420, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.005', 'Data owner', 'docs/MASTER_SPECIFICATION.md', 421, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.006', 'Source of truth designation', 'docs/MASTER_SPECIFICATION.md', 422, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.007', 'Data types', 'docs/MASTER_SPECIFICATION.md', 423, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.008', 'Access method', 'docs/MASTER_SPECIFICATION.md', 424, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.009', 'API availability', 'docs/MASTER_SPECIFICATION.md', 425, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.010', 'Webhook availability', 'docs/MASTER_SPECIFICATION.md', 426, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.011', 'Authentication method', 'docs/MASTER_SPECIFICATION.md', 427, 'SPEC-11', 'Every data source should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.012', 'Read/write permissions', 'docs/MASTER_SPECIFICATION.md', 428, 'SPEC-11', 'Every data source should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.013', 'Synchronization direction', 'docs/MASTER_SPECIFICATION.md', 429, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.014', 'Synchronization frequency', 'docs/MASTER_SPECIFICATION.md', 430, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.015', 'Rate limits', 'docs/MASTER_SPECIFICATION.md', 431, 'SPEC-11', 'Every data source should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.016', 'Data sensitivity', 'docs/MASTER_SPECIFICATION.md', 432, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.017', 'Retention requirements', 'docs/MASTER_SPECIFICATION.md', 433, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.018', 'Integration costs', 'docs/MASTER_SPECIFICATION.md', 434, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.019', 'Technical feasibility', 'docs/MASTER_SPECIFICATION.md', 435, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.020', 'Responsible party', 'docs/MASTER_SPECIFICATION.md', 436, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.021', 'Access authorization status', 'docs/MASTER_SPECIFICATION.md', 437, 'SPEC-11', 'Every data source should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.022', 'Testing status', 'docs/MASTER_SPECIFICATION.md', 438, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.023', 'Fallback strategy', 'docs/MASTER_SPECIFICATION.md', 439, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.024', 'Documentation links', 'docs/MASTER_SPECIFICATION.md', 440, 'SPEC-11', 'Every data source should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.025', 'Excel', 'docs/MASTER_SPECIFICATION.md', 444, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.026', 'Google Sheets', 'docs/MASTER_SPECIFICATION.md', 445, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.027', 'CSV', 'docs/MASTER_SPECIFICATION.md', 446, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.028', 'Existing databases', 'docs/MASTER_SPECIFICATION.md', 447, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.029', 'REST APIs', 'docs/MASTER_SPECIFICATION.md', 448, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.030', 'GraphQL APIs', 'docs/MASTER_SPECIFICATION.md', 449, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.031', 'Webhooks', 'docs/MASTER_SPECIFICATION.md', 450, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.032', 'RSS feeds', 'docs/MASTER_SPECIFICATION.md', 451, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.033', 'Accounting platforms', 'docs/MASTER_SPECIFICATION.md', 452, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.034', 'CRM platforms', 'docs/MASTER_SPECIFICATION.md', 453, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.035', 'Payroll platforms', 'docs/MASTER_SPECIFICATION.md', 454, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.036', 'GPS providers', 'docs/MASTER_SPECIFICATION.md', 455, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.037', 'Email services', 'docs/MASTER_SPECIFICATION.md', 456, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.038', 'Manual entry', 'docs/MASTER_SPECIFICATION.md', 457, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.039', 'Scheduled file imports', 'docs/MASTER_SPECIFICATION.md', 458, 'SPEC-11', 'Support data sources such as', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.040', 'Do not store credentials or API secrets in ordinary project records', 'docs/MASTER_SPECIFICATION.md', 460, 'SPEC-11', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-11.041', 'Unverified integrations must be clearly distinguished from confirmed integrations', 'docs/MASTER_SPECIFICATION.md', 462, 'SPEC-11', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.001', 'Create a centralized requirements register for every project', 'docs/MASTER_SPECIFICATION.md', 468, 'SPEC-12', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.002', 'Unique identifier', 'docs/MASTER_SPECIFICATION.md', 472, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.003', 'Title', 'docs/MASTER_SPECIFICATION.md', 473, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.004', 'Description', 'docs/MASTER_SPECIFICATION.md', 474, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.005', 'Business justification', 'docs/MASTER_SPECIFICATION.md', 475, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.006', 'Originating discovery response', 'docs/MASTER_SPECIFICATION.md', 476, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.007', 'Originating meeting or decision', 'docs/MASTER_SPECIFICATION.md', 477, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.008', 'Requirement category', 'docs/MASTER_SPECIFICATION.md', 478, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.009', 'Priority', 'docs/MASTER_SPECIFICATION.md', 479, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.010', 'Functional or nonfunctional classification', 'docs/MASTER_SPECIFICATION.md', 480, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.011', 'Acceptance criteria', 'docs/MASTER_SPECIFICATION.md', 481, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.012', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 482, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.013', 'Associated data sources', 'docs/MASTER_SPECIFICATION.md', 483, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.014', 'Associated application module', 'docs/MASTER_SPECIFICATION.md', 484, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.015', 'Associated pricing component', 'docs/MASTER_SPECIFICATION.md', 485, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.016', 'Scope status', 'docs/MASTER_SPECIFICATION.md', 486, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.017', 'Approval status', 'docs/MASTER_SPECIFICATION.md', 487, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.018', 'Implementation status', 'docs/MASTER_SPECIFICATION.md', 488, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.019', 'Testing status', 'docs/MASTER_SPECIFICATION.md', 489, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.020', 'Assigned owner', 'docs/MASTER_SPECIFICATION.md', 490, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.021', 'Revision history', 'docs/MASTER_SPECIFICATION.md', 491, 'SPEC-12', 'Each requirement must have', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.022', 'Functional', 'docs/MASTER_SPECIFICATION.md', 495, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.023', 'User experience', 'docs/MASTER_SPECIFICATION.md', 496, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.024', 'Branding', 'docs/MASTER_SPECIFICATION.md', 497, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.025', 'Data', 'docs/MASTER_SPECIFICATION.md', 498, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.026', 'Integration', 'docs/MASTER_SPECIFICATION.md', 499, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.027', 'Security', 'docs/MASTER_SPECIFICATION.md', 500, 'SPEC-12', 'Support requirement categories including', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.028', 'Accessibility', 'docs/MASTER_SPECIFICATION.md', 501, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.029', 'Performance', 'docs/MASTER_SPECIFICATION.md', 502, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.030', 'Reporting', 'docs/MASTER_SPECIFICATION.md', 503, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.031', 'Infrastructure', 'docs/MASTER_SPECIFICATION.md', 504, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.032', 'Compliance', 'docs/MASTER_SPECIFICATION.md', 505, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.033', 'Maintenance', 'docs/MASTER_SPECIFICATION.md', 506, 'SPEC-12', 'Support requirement categories including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.034', 'Proposed', 'docs/MASTER_SPECIFICATION.md', 510, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.035', 'Under review', 'docs/MASTER_SPECIFICATION.md', 511, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.036', 'Approved', 'docs/MASTER_SPECIFICATION.md', 512, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.037', 'Rejected', 'docs/MASTER_SPECIFICATION.md', 513, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.038', 'Deferred', 'docs/MASTER_SPECIFICATION.md', 514, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.039', 'Included in scope', 'docs/MASTER_SPECIFICATION.md', 515, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.040', 'Optional enhancement', 'docs/MASTER_SPECIFICATION.md', 516, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.041', 'In development', 'docs/MASTER_SPECIFICATION.md', 517, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.042', 'Implemented', 'docs/MASTER_SPECIFICATION.md', 518, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.043', 'Tested', 'docs/MASTER_SPECIFICATION.md', 519, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.044', 'Accepted', 'docs/MASTER_SPECIFICATION.md', 520, 'SPEC-12', 'Support requirements being', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.045', 'Allow requirements to generate engineering tasks and acceptance test cases', 'docs/MASTER_SPECIFICATION.md', 522, 'SPEC-12', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.046', 'Do not automatically treat questionnaire responses as approved requirements', 'docs/MASTER_SPECIFICATION.md', 524, 'SPEC-12', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-12.047', 'Approved requirements must be versioned and protected against silent modification', 'docs/MASTER_SPECIFICATION.md', 530, 'SPEC-12', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.001', 'Build a configurable proposal and pricing system', 'docs/MASTER_SPECIFICATION.md', 534, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.002', 'Base application packages', 'docs/MASTER_SPECIFICATION.md', 538, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.003', 'Individual modules', 'docs/MASTER_SPECIFICATION.md', 539, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.004', 'Optional enhancements', 'docs/MASTER_SPECIFICATION.md', 540, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.005', 'Integration fees', 'docs/MASTER_SPECIFICATION.md', 541, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.006', 'Data migration', 'docs/MASTER_SPECIFICATION.md', 542, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.007', 'Custom development', 'docs/MASTER_SPECIFICATION.md', 543, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.008', 'Training', 'docs/MASTER_SPECIFICATION.md', 544, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.009', 'Hosting', 'docs/MASTER_SPECIFICATION.md', 545, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.010', 'Annual maintenance', 'docs/MASTER_SPECIFICATION.md', 546, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.011', 'Discounts', 'docs/MASTER_SPECIFICATION.md', 547, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.012', 'Taxes where applicable', 'docs/MASTER_SPECIFICATION.md', 548, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.013', 'Recurring third-party costs', 'docs/MASTER_SPECIFICATION.md', 549, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.014', 'Payment milestones', 'docs/MASTER_SPECIFICATION.md', 550, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.015', 'Deposits', 'docs/MASTER_SPECIFICATION.md', 551, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.016', 'Change orders', 'docs/MASTER_SPECIFICATION.md', 552, 'SPEC-13', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.017', 'Establish a centralized pricing catalog', 'docs/MASTER_SPECIFICATION.md', 554, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.018', 'Standard retail price', 'docs/MASTER_SPECIFICATION.md', 558, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.019', 'Minimum authorized price', 'docs/MASTER_SPECIFICATION.md', 559, 'SPEC-13', 'Each pricing component should contain', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.020', 'Estimated delivery cost', 'docs/MASTER_SPECIFICATION.md', 560, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.021', 'Estimated development hours', 'docs/MASTER_SPECIFICATION.md', 561, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.022', 'Complexity adjustments', 'docs/MASTER_SPECIFICATION.md', 562, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.023', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 563, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.024', 'Maintenance implications', 'docs/MASTER_SPECIFICATION.md', 564, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.025', 'Customer-facing description', 'docs/MASTER_SPECIFICATION.md', 565, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.026', 'Internal notes', 'docs/MASTER_SPECIFICATION.md', 566, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.027', 'Applicable industries', 'docs/MASTER_SPECIFICATION.md', 567, 'SPEC-13', 'Each pricing component should contain', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.028', 'Essential application: $5,000', 'docs/MASTER_SPECIFICATION.md', 571, 'SPEC-13', 'Initial example pricing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.029', 'Professional application: $7,500', 'docs/MASTER_SPECIFICATION.md', 572, 'SPEC-13', 'Initial example pricing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.030', 'Business systems: $10,000+', 'docs/MASTER_SPECIFICATION.md', 573, 'SPEC-13', 'Initial example pricing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.031', 'Standard maintenance: $750 annually', 'docs/MASTER_SPECIFICATION.md', 574, 'SPEC-13', 'Initial example pricing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.032', 'Priority maintenance: $1,000 annually', 'docs/MASTER_SPECIFICATION.md', 575, 'SPEC-13', 'Initial example pricing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.033', 'All prices must be configurable', 'docs/MASTER_SPECIFICATION.md', 577, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.034', 'Do not hardcode commercial policies into application logic', 'docs/MASTER_SPECIFICATION.md', 579, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.035', 'Labor hours recovered', 'docs/MASTER_SPECIFICATION.md', 583, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.036', 'Productive capacity recovered', 'docs/MASTER_SPECIFICATION.md', 584, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.037', 'Existing software expenses eliminated', 'docs/MASTER_SPECIFICATION.md', 585, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.038', 'Avoidable operational errors', 'docs/MASTER_SPECIFICATION.md', 586, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.039', 'Estimated economic benefit', 'docs/MASTER_SPECIFICATION.md', 587, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.040', 'Estimated payback period', 'docs/MASTER_SPECIFICATION.md', 588, 'SPEC-13', 'Include an internal customer value calculator that estimates', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.041', 'Clearly distinguish estimated benefits from guaranteed cash savings', 'docs/MASTER_SPECIFICATION.md', 590, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.042', 'Executive summary', 'docs/MASTER_SPECIFICATION.md', 594, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.043', 'Identified business problems', 'docs/MASTER_SPECIFICATION.md', 595, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.044', 'Proposed solution', 'docs/MASTER_SPECIFICATION.md', 596, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.045', 'Included features', 'docs/MASTER_SPECIFICATION.md', 597, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.046', 'Optional enhancements', 'docs/MASTER_SPECIFICATION.md', 598, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.047', 'Exclusions', 'docs/MASTER_SPECIFICATION.md', 599, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.048', 'Project timeline', 'docs/MASTER_SPECIFICATION.md', 600, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.049', 'Investment', 'docs/MASTER_SPECIFICATION.md', 601, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.050', 'Payment schedule', 'docs/MASTER_SPECIFICATION.md', 602, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.051', 'Maintenance options', 'docs/MASTER_SPECIFICATION.md', 603, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.052', 'Acceptance criteria', 'docs/MASTER_SPECIFICATION.md', 604, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.053', 'Relevant terms', 'docs/MASTER_SPECIFICATION.md', 605, 'SPEC-13', 'Generate professional customer-facing proposals with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-13.054', 'Preserve every proposal revision', 'docs/MASTER_SPECIFICATION.md', 607, 'SPEC-13', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.001', 'This is a major commercial feature and must be treated as a core module', 'docs/MASTER_SPECIFICATION.md', 611, 'SPEC-14', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.002', 'Create a personalized customer-facing enhancement marketplace', 'docs/MASTER_SPECIFICATION.md', 613, 'SPEC-14', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.003', 'Customers should be able to browse additional capabilities that are relevant to their business and existing application', 'docs/MASTER_SPECIFICATION.md', 615, 'SPEC-14', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.004', 'Name', 'docs/MASTER_SPECIFICATION.md', 619, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.005', 'Description', 'docs/MASTER_SPECIFICATION.md', 620, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.006', 'Business benefit', 'docs/MASTER_SPECIFICATION.md', 621, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.007', 'Features', 'docs/MASTER_SPECIFICATION.md', 622, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.008', 'Screenshots', 'docs/MASTER_SPECIFICATION.md', 623, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.009', 'Demonstration links', 'docs/MASTER_SPECIFICATION.md', 624, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.010', 'One-time price or estimated price', 'docs/MASTER_SPECIFICATION.md', 625, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.011', 'Recurring costs, if applicable', 'docs/MASTER_SPECIFICATION.md', 626, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.012', 'Compatibility', 'docs/MASTER_SPECIFICATION.md', 627, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.013', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 628, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.014', 'Estimated delivery implications', 'docs/MASTER_SPECIFICATION.md', 629, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.015', 'Maintenance implications', 'docs/MASTER_SPECIFICATION.md', 630, 'SPEC-14', 'Each enhancement should display', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.016', 'Automated customer notifications', 'docs/MASTER_SPECIFICATION.md', 634, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.017', 'Accounting integrations', 'docs/MASTER_SPECIFICATION.md', 635, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.018', 'Customer self-service portals', 'docs/MASTER_SPECIFICATION.md', 636, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.019', 'Advanced reporting', 'docs/MASTER_SPECIFICATION.md', 637, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.020', 'Mobile field operations', 'docs/MASTER_SPECIFICATION.md', 638, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.021', 'Digital inspections', 'docs/MASTER_SPECIFICATION.md', 639, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.022', 'Employee timekeeping', 'docs/MASTER_SPECIFICATION.md', 640, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.023', 'Multi-location functionality', 'docs/MASTER_SPECIFICATION.md', 641, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.024', 'Document generation', 'docs/MASTER_SPECIFICATION.md', 642, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.025', 'Automated workflows', 'docs/MASTER_SPECIFICATION.md', 643, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.026', 'Customer communication tools', 'docs/MASTER_SPECIFICATION.md', 644, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.027', 'Inventory management', 'docs/MASTER_SPECIFICATION.md', 645, 'SPEC-14', 'Example enhancements', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.028', 'Create enhancements', 'docs/MASTER_SPECIFICATION.md', 649, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.029', 'Set pricing', 'docs/MASTER_SPECIFICATION.md', 650, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.030', 'Assign industry compatibility', 'docs/MASTER_SPECIFICATION.md', 651, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.031', 'Establish dependencies', 'docs/MASTER_SPECIFICATION.md', 652, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.032', 'Associate reusable engineering assets', 'docs/MASTER_SPECIFICATION.md', 653, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.033', 'Publish enhancements globally', 'docs/MASTER_SPECIFICATION.md', 654, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.034', 'Publish enhancements selectively', 'docs/MASTER_SPECIFICATION.md', 655, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.035', 'Recommend enhancements to specific customers', 'docs/MASTER_SPECIFICATION.md', 656, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.036', 'Unpublish unavailable enhancements', 'docs/MASTER_SPECIFICATION.md', 657, 'SPEC-14', 'Allow internal personnel to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.037', 'Individual enhancement pricing', 'docs/MASTER_SPECIFICATION.md', 661, 'SPEC-14', 'The customer should be able to select multiple enhancements and see', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.038', 'Combined additional investment', 'docs/MASTER_SPECIFICATION.md', 662, 'SPEC-14', 'The customer should be able to select multiple enhancements and see', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.039', 'Estimated deposit', 'docs/MASTER_SPECIFICATION.md', 663, 'SPEC-14', 'The customer should be able to select multiple enhancements and see', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.040', 'Revised project investment', 'docs/MASTER_SPECIFICATION.md', 664, 'SPEC-14', 'The customer should be able to select multiple enhancements and see', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.041', 'Potential recurring expenses', 'docs/MASTER_SPECIFICATION.md', 665, 'SPEC-14', 'The customer should be able to select multiple enhancements and see', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.042', 'Create an internal enhancement request record', 'docs/MASTER_SPECIFICATION.md', 673, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.043', 'Notify the appropriate studio personnel', 'docs/MASTER_SPECIFICATION.md', 674, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.044', 'Generate a technical feasibility review task', 'docs/MASTER_SPECIFICATION.md', 675, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.045', 'Initiate a consultation scheduling workflow', 'docs/MASTER_SPECIFICATION.md', 676, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.046', 'Generate draft enhancement requirements', 'docs/MASTER_SPECIFICATION.md', 677, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.047', 'Determine dependencies and timeline implications', 'docs/MASTER_SPECIFICATION.md', 678, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.048', 'Prepare a revised proposal or change order', 'docs/MASTER_SPECIFICATION.md', 679, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.049', 'Request customer approval', 'docs/MASTER_SPECIFICATION.md', 680, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.050', 'Obtain required agreement or amendment', 'docs/MASTER_SPECIFICATION.md', 681, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.051', 'Generate the applicable deposit or invoice', 'docs/MASTER_SPECIFICATION.md', 682, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.052', 'Verify payment when required', 'docs/MASTER_SPECIFICATION.md', 683, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.053', 'Authorize development', 'docs/MASTER_SPECIFICATION.md', 684, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.054', 'Update approved requirements', 'docs/MASTER_SPECIFICATION.md', 685, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.055', 'Generate engineering tasks', 'docs/MASTER_SPECIFICATION.md', 686, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.056', 'Generate acceptance test cases', 'docs/MASTER_SPECIFICATION.md', 687, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.057', 'Update customer-facing project milestones', 'docs/MASTER_SPECIFICATION.md', 688, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.058', 'Update project financial records', 'docs/MASTER_SPECIFICATION.md', 689, 'SPEC-14', 'Enhancement request workflow / When a customer submits an enhancement request', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.059', 'These updates must be coordinated through reliable, auditable transactions and workflow events', 'docs/MASTER_SPECIFICATION.md', 691, 'SPEC-14', 'Enhancement request workflow', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.060', 'Support configurable payment rules based on project stage', 'docs/MASTER_SPECIFICATION.md', 695, 'SPEC-14', 'Phase-dependent payment rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.061', 'Discovery: include enhancement in initial proposal', 'docs/MASTER_SPECIFICATION.md', 699, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.062', 'Proposal pending: revise proposal', 'docs/MASTER_SPECIFICATION.md', 700, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.063', 'Contracted: 50% enhancement deposit', 'docs/MASTER_SPECIFICATION.md', 701, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.064', 'Design: 50% enhancement deposit', 'docs/MASTER_SPECIFICATION.md', 702, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.065', 'Development: 50% enhancement deposit', 'docs/MASTER_SPECIFICATION.md', 703, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.066', 'Testing: 75% enhancement deposit', 'docs/MASTER_SPECIFICATION.md', 704, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.067', 'Ready for launch: 100% or separate scheduled work', 'docs/MASTER_SPECIFICATION.md', 705, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.068', 'Post-launch: new enhancement work order', 'docs/MASTER_SPECIFICATION.md', 706, 'SPEC-14', 'Phase-dependent payment rules / Example defaults', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-14.069', 'Support authorized exceptions and record the reason for every exception', 'docs/MASTER_SPECIFICATION.md', 710, 'SPEC-14', 'Phase-dependent payment rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.001', 'Create a configurable project lifecycle with mandatory completion gates', 'docs/MASTER_SPECIFICATION.md', 714, 'SPEC-15', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.002', 'Lead qualification', 'docs/MASTER_SPECIFICATION.md', 718, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.003', 'Discovery', 'docs/MASTER_SPECIFICATION.md', 719, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.004', 'Solution planning', 'docs/MASTER_SPECIFICATION.md', 720, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.005', 'Commercial approval', 'docs/MASTER_SPECIFICATION.md', 721, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.006', 'Creative design', 'docs/MASTER_SPECIFICATION.md', 722, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.007', 'Development', 'docs/MASTER_SPECIFICATION.md', 723, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.008', 'Quality assurance', 'docs/MASTER_SPECIFICATION.md', 724, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.009', 'Customer acceptance', 'docs/MASTER_SPECIFICATION.md', 725, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.010', 'Production delivery', 'docs/MASTER_SPECIFICATION.md', 726, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.011', 'Warranty', 'docs/MASTER_SPECIFICATION.md', 727, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.012', 'Maintenance', 'docs/MASTER_SPECIFICATION.md', 728, 'SPEC-15', 'Default internal phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.013', 'Required tasks', 'docs/MASTER_SPECIFICATION.md', 732, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.014', 'Optional tasks', 'docs/MASTER_SPECIFICATION.md', 733, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.015', 'Assigned owners', 'docs/MASTER_SPECIFICATION.md', 734, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.016', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 735, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.017', 'Due dates', 'docs/MASTER_SPECIFICATION.md', 736, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.018', 'Required documents', 'docs/MASTER_SPECIFICATION.md', 737, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.019', 'Required approvals', 'docs/MASTER_SPECIFICATION.md', 738, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.020', 'Payment requirements', 'docs/MASTER_SPECIFICATION.md', 739, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.021', 'Completion criteria', 'docs/MASTER_SPECIFICATION.md', 740, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.022', 'Customer-facing descriptions', 'docs/MASTER_SPECIFICATION.md', 741, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.023', 'Internal descriptions', 'docs/MASTER_SPECIFICATION.md', 742, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.024', 'Automated notifications', 'docs/MASTER_SPECIFICATION.md', 743, 'SPEC-15', 'Each phase must support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.025', 'Authorized exceptions', 'docs/MASTER_SPECIFICATION.md', 744, 'SPEC-15', 'Each phase must support', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.026', 'Do not permit ordinary progression when mandatory completion criteria are unsatisfied', 'docs/MASTER_SPECIFICATION.md', 746, 'SPEC-15', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.027', 'Exceptions must require appropriate permissions and an audit record', 'docs/MASTER_SPECIFICATION.md', 748, 'SPEC-15', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.028', 'Security-critical gates should not be casually bypassable', 'docs/MASTER_SPECIFICATION.md', 750, 'SPEC-15', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-15.029', 'Support parallel workstreams when dependencies permit', 'docs/MASTER_SPECIFICATION.md', 752, 'SPEC-15', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.001', 'The customer-facing project tracker is a primary design feature', 'docs/MASTER_SPECIFICATION.md', 756, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.002', 'Take inspiration from the Domino''s Pizza Tracker, but create a sophisticated, professional enterprise software experience', 'docs/MASTER_SPECIFICATION.md', 758, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.003', 'Where their project currently stands', 'docs/MASTER_SPECIFICATION.md', 762, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.004', 'What has been completed', 'docs/MASTER_SPECIFICATION.md', 763, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.005', 'What is currently being worked on', 'docs/MASTER_SPECIFICATION.md', 764, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.006', 'What happens next', 'docs/MASTER_SPECIFICATION.md', 765, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.007', 'What requires their attention', 'docs/MASTER_SPECIFICATION.md', 766, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.008', 'Whether any dependencies are outstanding', 'docs/MASTER_SPECIFICATION.md', 767, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.009', 'When the project is expected to be delivered', 'docs/MASTER_SPECIFICATION.md', 768, 'SPEC-16', 'The customer should immediately understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.010', 'Discovery', 'docs/MASTER_SPECIFICATION.md', 772, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.011', 'Planning', 'docs/MASTER_SPECIFICATION.md', 773, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.012', 'Design', 'docs/MASTER_SPECIFICATION.md', 774, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.013', 'Development', 'docs/MASTER_SPECIFICATION.md', 775, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.014', 'Testing', 'docs/MASTER_SPECIFICATION.md', 776, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.015', 'Launch', 'docs/MASTER_SPECIFICATION.md', 777, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.016', 'Warranty and support', 'docs/MASTER_SPECIFICATION.md', 778, 'SPEC-16', 'Simplified customer-facing phases', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.017', 'Phase description', 'docs/MASTER_SPECIFICATION.md', 782, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.018', 'Completed milestones', 'docs/MASTER_SPECIFICATION.md', 783, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.019', 'Current milestones', 'docs/MASTER_SPECIFICATION.md', 784, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.020', 'Upcoming milestones', 'docs/MASTER_SPECIFICATION.md', 785, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.021', 'Relevant files', 'docs/MASTER_SPECIFICATION.md', 786, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.022', 'Relevant approvals', 'docs/MASTER_SPECIFICATION.md', 787, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.023', 'Progress updates', 'docs/MASTER_SPECIFICATION.md', 788, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.024', 'Customer action items', 'docs/MASTER_SPECIFICATION.md', 789, 'SPEC-16', 'Allow customers to select individual phases to view', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.025', 'Project progress must be derived from meaningful milestones and verified work rather than arbitrary percentages', 'docs/MASTER_SPECIFICATION.md', 791, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.026', 'Do not allow the interface to falsely communicate that a project is nearly complete when critical dependencies remain unresolved', 'docs/MASTER_SPECIFICATION.md', 793, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.027', 'Include a chronological activity feed', 'docs/MASTER_SPECIFICATION.md', 797, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-16.028', 'Allow internal personnel to publish customer-friendly progress updates', 'docs/MASTER_SPECIFICATION.md', 799, 'SPEC-16', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.001', 'Build a visual asset review and approval system', 'docs/MASTER_SPECIFICATION.md', 803, 'SPEC-17', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.002', 'Logos', 'docs/MASTER_SPECIFICATION.md', 807, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.003', 'Brand concepts', 'docs/MASTER_SPECIFICATION.md', 808, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.004', 'Color palettes', 'docs/MASTER_SPECIFICATION.md', 809, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.005', 'Typography', 'docs/MASTER_SPECIFICATION.md', 810, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.006', 'Application screenshots', 'docs/MASTER_SPECIFICATION.md', 811, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.007', 'Desktop layouts', 'docs/MASTER_SPECIFICATION.md', 812, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.008', 'Mobile layouts', 'docs/MASTER_SPECIFICATION.md', 813, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.009', 'Individual application pages', 'docs/MASTER_SPECIFICATION.md', 814, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.010', 'Workflow diagrams', 'docs/MASTER_SPECIFICATION.md', 815, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.011', 'Interactive prototypes', 'docs/MASTER_SPECIFICATION.md', 816, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.012', 'Demonstration videos', 'docs/MASTER_SPECIFICATION.md', 817, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.013', 'Sandbox links', 'docs/MASTER_SPECIFICATION.md', 818, 'SPEC-17', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.014', 'Upload assets', 'docs/MASTER_SPECIFICATION.md', 822, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.015', 'Organize assets by project and category', 'docs/MASTER_SPECIFICATION.md', 823, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.016', 'Create revisions', 'docs/MASTER_SPECIFICATION.md', 824, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.017', 'Add descriptions', 'docs/MASTER_SPECIFICATION.md', 825, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.018', 'Publish assets for customer review', 'docs/MASTER_SPECIFICATION.md', 826, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.019', 'Request approval', 'docs/MASTER_SPECIFICATION.md', 827, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.020', 'Set approval deadlines', 'docs/MASTER_SPECIFICATION.md', 828, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.021', 'Withdraw outdated review requests', 'docs/MASTER_SPECIFICATION.md', 829, 'SPEC-17', 'Internal users must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.022', 'View assets', 'docs/MASTER_SPECIFICATION.md', 833, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.023', 'Compare revisions', 'docs/MASTER_SPECIFICATION.md', 834, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.024', 'Leave comments', 'docs/MASTER_SPECIFICATION.md', 835, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.025', 'Request changes', 'docs/MASTER_SPECIFICATION.md', 836, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.026', 'Approve specific revisions', 'docs/MASTER_SPECIFICATION.md', 837, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.027', 'Reject specific revisions', 'docs/MASTER_SPECIFICATION.md', 838, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.028', 'Review approval history', 'docs/MASTER_SPECIFICATION.md', 839, 'SPEC-17', 'Customers must be able to', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.029', 'Exact asset revision', 'docs/MASTER_SPECIFICATION.md', 843, 'SPEC-17', 'Every approval must identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.030', 'Approving person', 'docs/MASTER_SPECIFICATION.md', 844, 'SPEC-17', 'Every approval must identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.031', 'Approval authority', 'docs/MASTER_SPECIFICATION.md', 845, 'SPEC-17', 'Every approval must identify', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.032', 'Timestamp', 'docs/MASTER_SPECIFICATION.md', 846, 'SPEC-17', 'Every approval must identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.033', 'Associated feedback', 'docs/MASTER_SPECIFICATION.md', 847, 'SPEC-17', 'Every approval must identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-17.034', 'Associated project and requirement', 'docs/MASTER_SPECIFICATION.md', 848, 'SPEC-17', 'Every approval must identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.001', 'Create an internal engineering workspace', 'docs/MASTER_SPECIFICATION.md', 854, 'SPEC-18', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.002', 'Universal engineering standards', 'docs/MASTER_SPECIFICATION.md', 858, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.003', 'Approved project requirements', 'docs/MASTER_SPECIFICATION.md', 859, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.004', 'Industry blueprints', 'docs/MASTER_SPECIFICATION.md', 860, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.005', 'Selected enhancements', 'docs/MASTER_SPECIFICATION.md', 861, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.006', 'Data sources', 'docs/MASTER_SPECIFICATION.md', 862, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.007', 'Integration requirements', 'docs/MASTER_SPECIFICATION.md', 863, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.008', 'Security requirements', 'docs/MASTER_SPECIFICATION.md', 864, 'SPEC-18', 'Development checklists should be generated from', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.009', 'Deployment requirements', 'docs/MASTER_SPECIFICATION.md', 865, 'SPEC-18', 'Development checklists should be generated from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.010', 'Repository creation', 'docs/MASTER_SPECIFICATION.md', 871, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.011', 'Development environment', 'docs/MASTER_SPECIFICATION.md', 872, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.012', 'Database architecture', 'docs/MASTER_SPECIFICATION.md', 873, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.013', 'Authentication', 'docs/MASTER_SPECIFICATION.md', 874, 'SPEC-18', 'Foundation', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.014', 'Authorization', 'docs/MASTER_SPECIFICATION.md', 875, 'SPEC-18', 'Foundation', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.015', 'User roles', 'docs/MASTER_SPECIFICATION.md', 876, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.016', 'Logging', 'docs/MASTER_SPECIFICATION.md', 877, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.017', 'Application configuration', 'docs/MASTER_SPECIFICATION.md', 878, 'SPEC-18', 'Foundation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.018', 'Navigation', 'docs/MASTER_SPECIFICATION.md', 882, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.019', 'Dashboard', 'docs/MASTER_SPECIFICATION.md', 883, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.020', 'Core modules', 'docs/MASTER_SPECIFICATION.md', 884, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.021', 'Customer-specific features', 'docs/MASTER_SPECIFICATION.md', 885, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.022', 'Reporting', 'docs/MASTER_SPECIFICATION.md', 886, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.023', 'Mobile responsiveness', 'docs/MASTER_SPECIFICATION.md', 887, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.024', 'Workflow automation', 'docs/MASTER_SPECIFICATION.md', 888, 'SPEC-18', 'Application development', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.025', 'Source validation', 'docs/MASTER_SPECIFICATION.md', 892, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.026', 'Data migration', 'docs/MASTER_SPECIFICATION.md', 893, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.027', 'API integrations', 'docs/MASTER_SPECIFICATION.md', 894, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.028', 'Synchronization', 'docs/MASTER_SPECIFICATION.md', 895, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.029', 'Error handling', 'docs/MASTER_SPECIFICATION.md', 896, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.030', 'Reconciliation', 'docs/MASTER_SPECIFICATION.md', 897, 'SPEC-18', 'Data and integrations', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.031', 'Functional testing', 'docs/MASTER_SPECIFICATION.md', 901, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.032', 'Access-control testing', 'docs/MASTER_SPECIFICATION.md', 902, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.033', 'Data isolation testing', 'docs/MASTER_SPECIFICATION.md', 903, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.034', 'Integration testing', 'docs/MASTER_SPECIFICATION.md', 904, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.035', 'Backup verification', 'docs/MASTER_SPECIFICATION.md', 905, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.036', 'Recovery testing', 'docs/MASTER_SPECIFICATION.md', 906, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.037', 'Performance review', 'docs/MASTER_SPECIFICATION.md', 907, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.038', 'Accessibility review', 'docs/MASTER_SPECIFICATION.md', 908, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.039', 'Defect resolution', 'docs/MASTER_SPECIFICATION.md', 909, 'SPEC-18', 'Quality and security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.040', 'Production configuration', 'docs/MASTER_SPECIFICATION.md', 913, 'SPEC-18', 'Delivery preparation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.041', 'Documentation', 'docs/MASTER_SPECIFICATION.md', 914, 'SPEC-18', 'Delivery preparation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.042', 'Training', 'docs/MASTER_SPECIFICATION.md', 915, 'SPEC-18', 'Delivery preparation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.043', 'Customer acceptance', 'docs/MASTER_SPECIFICATION.md', 916, 'SPEC-18', 'Delivery preparation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.044', 'Deployment approval', 'docs/MASTER_SPECIFICATION.md', 917, 'SPEC-18', 'Delivery preparation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.045', 'Unique identifier', 'docs/MASTER_SPECIFICATION.md', 921, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.046', 'Associated requirement', 'docs/MASTER_SPECIFICATION.md', 922, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.047', 'Assigned person or agent', 'docs/MASTER_SPECIFICATION.md', 923, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.048', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 924, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.049', 'Estimated effort', 'docs/MASTER_SPECIFICATION.md', 925, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.050', 'Actual effort', 'docs/MASTER_SPECIFICATION.md', 926, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.051', 'Status', 'docs/MASTER_SPECIFICATION.md', 927, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.052', 'Priority', 'docs/MASTER_SPECIFICATION.md', 928, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.053', 'Due date', 'docs/MASTER_SPECIFICATION.md', 929, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.054', 'Repository links', 'docs/MASTER_SPECIFICATION.md', 930, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.055', 'Branch references', 'docs/MASTER_SPECIFICATION.md', 931, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.056', 'Commit references', 'docs/MASTER_SPECIFICATION.md', 932, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.057', 'Pull request references', 'docs/MASTER_SPECIFICATION.md', 933, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.058', 'Screenshots', 'docs/MASTER_SPECIFICATION.md', 934, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.059', 'Test evidence', 'docs/MASTER_SPECIFICATION.md', 935, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.060', 'Completion notes', 'docs/MASTER_SPECIFICATION.md', 936, 'SPEC-18', 'Delivery preparation / Each task should support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-18.061', 'Do not allow AI-generated completion claims to substitute for required verification evidence', 'docs/MASTER_SPECIFICATION.md', 938, 'SPEC-18', 'Delivery preparation', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.001', 'Build a prompt generation studio capable of assembling project-specific engineering directives', 'docs/MASTER_SPECIFICATION.md', 942, 'SPEC-19', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.002', 'Claude Code', 'docs/MASTER_SPECIFICATION.md', 946, 'SPEC-19', 'Support target environments including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.003', 'Codex', 'docs/MASTER_SPECIFICATION.md', 947, 'SPEC-19', 'Support target environments including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.004', 'Base44', 'docs/MASTER_SPECIFICATION.md', 948, 'SPEC-19', 'Support target environments including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.005', 'Other configurable AI development environments', 'docs/MASTER_SPECIFICATION.md', 949, 'SPEC-19', 'Support target environments including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.006', 'Architecture planning', 'docs/MASTER_SPECIFICATION.md', 953, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.007', 'Complete application build', 'docs/MASTER_SPECIFICATION.md', 954, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.008', 'Individual module development', 'docs/MASTER_SPECIFICATION.md', 955, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.009', 'Integration development', 'docs/MASTER_SPECIFICATION.md', 956, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.010', 'Database design', 'docs/MASTER_SPECIFICATION.md', 957, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.011', 'UI/UX implementation', 'docs/MASTER_SPECIFICATION.md', 958, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.012', 'Security review', 'docs/MASTER_SPECIFICATION.md', 959, 'SPEC-19', 'Support prompt types including', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.013', 'Quality assurance', 'docs/MASTER_SPECIFICATION.md', 960, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.014', 'Defect correction', 'docs/MASTER_SPECIFICATION.md', 961, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.015', 'Deployment preparation', 'docs/MASTER_SPECIFICATION.md', 962, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.016', 'Documentation generation', 'docs/MASTER_SPECIFICATION.md', 963, 'SPEC-19', 'Support prompt types including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.017', 'Business profile', 'docs/MASTER_SPECIFICATION.md', 967, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.018', 'Discovery findings', 'docs/MASTER_SPECIFICATION.md', 968, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.019', 'Approved requirements', 'docs/MASTER_SPECIFICATION.md', 969, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.020', 'Acceptance criteria', 'docs/MASTER_SPECIFICATION.md', 970, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.021', 'Branding specifications', 'docs/MASTER_SPECIFICATION.md', 971, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.022', 'Approved screenshots', 'docs/MASTER_SPECIFICATION.md', 972, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.023', 'Data source registry', 'docs/MASTER_SPECIFICATION.md', 973, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.024', 'Integration specifications', 'docs/MASTER_SPECIFICATION.md', 974, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.025', 'Industry blueprints', 'docs/MASTER_SPECIFICATION.md', 975, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.026', 'Engineering standards', 'docs/MASTER_SPECIFICATION.md', 976, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.027', 'Security standards', 'docs/MASTER_SPECIFICATION.md', 977, 'SPEC-19', 'Allow users to select context from', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.028', 'Existing implementation evidence', 'docs/MASTER_SPECIFICATION.md', 978, 'SPEC-19', 'Allow users to select context from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.029', 'Generate complete, actionable prompts containing actual approved project context', 'docs/MASTER_SPECIFICATION.md', 980, 'SPEC-19', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.030', 'Copy to clipboard', 'docs/MASTER_SPECIFICATION.md', 984, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.031', 'Markdown export', 'docs/MASTER_SPECIFICATION.md', 985, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.032', 'Text export', 'docs/MASTER_SPECIFICATION.md', 986, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.033', 'Structured JSON export where useful', 'docs/MASTER_SPECIFICATION.md', 987, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.034', 'Prompt history', 'docs/MASTER_SPECIFICATION.md', 988, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.035', 'Prompt revisions', 'docs/MASTER_SPECIFICATION.md', 989, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.036', 'Associated engineering tasks', 'docs/MASTER_SPECIFICATION.md', 990, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.037', 'Target environment', 'docs/MASTER_SPECIFICATION.md', 991, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.038', 'Execution status', 'docs/MASTER_SPECIFICATION.md', 992, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.039', 'Implementation results', 'docs/MASTER_SPECIFICATION.md', 993, 'SPEC-19', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.040', 'Do not include secrets, unauthorized customer information or unrelated private data in generated prompts', 'docs/MASTER_SPECIFICATION.md', 995, 'SPEC-19', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-19.041', 'Do not assume that external AI agents can be automatically dispatched unless an authorized integration actually exists', 'docs/MASTER_SPECIFICATION.md', 997, 'SPEC-19', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.001', 'Create a comprehensive testing and defect management system', 'docs/MASTER_SPECIFICATION.md', 1001, 'SPEC-20', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.002', 'Unique identifier', 'docs/MASTER_SPECIFICATION.md', 1005, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.003', 'Associated requirement', 'docs/MASTER_SPECIFICATION.md', 1006, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.004', 'Test description', 'docs/MASTER_SPECIFICATION.md', 1007, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.005', 'Preconditions', 'docs/MASTER_SPECIFICATION.md', 1008, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.006', 'Test steps', 'docs/MASTER_SPECIFICATION.md', 1009, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.007', 'Expected result', 'docs/MASTER_SPECIFICATION.md', 1010, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.008', 'Actual result', 'docs/MASTER_SPECIFICATION.md', 1011, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.009', 'Environment', 'docs/MASTER_SPECIFICATION.md', 1012, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.010', 'Status', 'docs/MASTER_SPECIFICATION.md', 1013, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.011', 'Severity', 'docs/MASTER_SPECIFICATION.md', 1014, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.012', 'Evidence', 'docs/MASTER_SPECIFICATION.md', 1015, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.013', 'Tester', 'docs/MASTER_SPECIFICATION.md', 1016, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.014', 'Timestamp', 'docs/MASTER_SPECIFICATION.md', 1017, 'SPEC-20', 'Each test case should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.015', 'Functional tests', 'docs/MASTER_SPECIFICATION.md', 1021, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.016', 'Regression tests', 'docs/MASTER_SPECIFICATION.md', 1022, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.017', 'Security tests', 'docs/MASTER_SPECIFICATION.md', 1023, 'SPEC-20', 'Support', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.018', 'Integration tests', 'docs/MASTER_SPECIFICATION.md', 1024, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.019', 'Data integrity tests', 'docs/MASTER_SPECIFICATION.md', 1025, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.020', 'Accessibility tests', 'docs/MASTER_SPECIFICATION.md', 1026, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.021', 'Performance tests', 'docs/MASTER_SPECIFICATION.md', 1027, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.022', 'User acceptance tests', 'docs/MASTER_SPECIFICATION.md', 1028, 'SPEC-20', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.023', 'Create a defect registry', 'docs/MASTER_SPECIFICATION.md', 1030, 'SPEC-20', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.024', 'Defects', 'docs/MASTER_SPECIFICATION.md', 1034, 'SPEC-20', 'Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.025', 'Feature requests', 'docs/MASTER_SPECIFICATION.md', 1035, 'SPEC-20', 'Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.026', 'Scope changes', 'docs/MASTER_SPECIFICATION.md', 1036, 'SPEC-20', 'Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.027', 'Third-party issues', 'docs/MASTER_SPECIFICATION.md', 1037, 'SPEC-20', 'Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.028', 'Known limitations', 'docs/MASTER_SPECIFICATION.md', 1038, 'SPEC-20', 'Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-20.029', 'Critical unresolved defects must prevent production authorization', 'docs/MASTER_SPECIFICATION.md', 1040, 'SPEC-20', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.001', 'Provide a dedicated customer-facing application preview area', 'docs/MASTER_SPECIFICATION.md', 1044, 'SPEC-21', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.002', 'Sandbox URL', 'docs/MASTER_SPECIFICATION.md', 1048, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.003', 'Secure access instructions', 'docs/MASTER_SPECIFICATION.md', 1049, 'SPEC-21', 'Support', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.004', 'Build version', 'docs/MASTER_SPECIFICATION.md', 1050, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.005', 'Release notes', 'docs/MASTER_SPECIFICATION.md', 1051, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.006', 'Known limitations', 'docs/MASTER_SPECIFICATION.md', 1052, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.007', 'Features available for testing', 'docs/MASTER_SPECIFICATION.md', 1053, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.008', 'Customer acceptance checklist', 'docs/MASTER_SPECIFICATION.md', 1054, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.009', 'Feedback submission', 'docs/MASTER_SPECIFICATION.md', 1055, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.010', 'Screenshot attachments', 'docs/MASTER_SPECIFICATION.md', 1056, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.011', 'Defect reporting', 'docs/MASTER_SPECIFICATION.md', 1057, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.012', 'Enhancement requests', 'docs/MASTER_SPECIFICATION.md', 1058, 'SPEC-21', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.013', 'Customers should be able to verify agreed workflows individually', 'docs/MASTER_SPECIFICATION.md', 1060, 'SPEC-21', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.014', 'Approved requirements', 'docs/MASTER_SPECIFICATION.md', 1064, 'SPEC-21', 'Customer acceptance must be associated with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.015', 'Specific build version', 'docs/MASTER_SPECIFICATION.md', 1065, 'SPEC-21', 'Customer acceptance must be associated with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.016', 'Authorized approver', 'docs/MASTER_SPECIFICATION.md', 1066, 'SPEC-21', 'Customer acceptance must be associated with', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.017', 'Acceptance date', 'docs/MASTER_SPECIFICATION.md', 1067, 'SPEC-21', 'Customer acceptance must be associated with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.018', 'Outstanding exceptions', 'docs/MASTER_SPECIFICATION.md', 1068, 'SPEC-21', 'Customer acceptance must be associated with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-21.019', 'Relevant test evidence', 'docs/MASTER_SPECIFICATION.md', 1069, 'SPEC-21', 'Customer acceptance must be associated with', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.001', 'Create a centralized agreement and document management system', 'docs/MASTER_SPECIFICATION.md', 1075, 'SPEC-22', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.002', 'Mutual NDA', 'docs/MASTER_SPECIFICATION.md', 1079, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.003', 'Master Services Agreement', 'docs/MASTER_SPECIFICATION.md', 1080, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.004', 'Statement of Work', 'docs/MASTER_SPECIFICATION.md', 1081, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.005', 'Intellectual property agreement', 'docs/MASTER_SPECIFICATION.md', 1082, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.006', 'Data processing agreement', 'docs/MASTER_SPECIFICATION.md', 1083, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.007', 'Change orders', 'docs/MASTER_SPECIFICATION.md', 1084, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.008', 'Contract amendments', 'docs/MASTER_SPECIFICATION.md', 1085, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.009', 'Acceptance certificates', 'docs/MASTER_SPECIFICATION.md', 1086, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.010', 'Limited warranty agreements', 'docs/MASTER_SPECIFICATION.md', 1087, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.011', 'Maintenance agreements', 'docs/MASTER_SPECIFICATION.md', 1088, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.012', 'Hosting agreements', 'docs/MASTER_SPECIFICATION.md', 1089, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.013', 'Termination and handover documents', 'docs/MASTER_SPECIFICATION.md', 1090, 'SPEC-22', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.014', 'Allow reusable document templates', 'docs/MASTER_SPECIFICATION.md', 1092, 'SPEC-22', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.015', 'Support document versioning, customer review, external signature integration and manual verification of externally signed documents', 'docs/MASTER_SPECIFICATION.md', 1094, 'SPEC-22', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.016', 'Do not present generated legal templates as attorney-approved', 'docs/MASTER_SPECIFICATION.md', 1096, 'SPEC-22', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-22.017', 'Preserve signed documents and historical revisions', 'docs/MASTER_SPECIFICATION.md', 1098, 'SPEC-22', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.001', 'Build a project-level financial management system', 'docs/MASTER_SPECIFICATION.md', 1102, 'SPEC-23', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.002', 'Original contract value', 'docs/MASTER_SPECIFICATION.md', 1106, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.003', 'Approved enhancements', 'docs/MASTER_SPECIFICATION.md', 1107, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.004', 'Approved change orders', 'docs/MASTER_SPECIFICATION.md', 1108, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.005', 'Revised contract value', 'docs/MASTER_SPECIFICATION.md', 1109, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.006', 'Deposits required', 'docs/MASTER_SPECIFICATION.md', 1110, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.007', 'Deposits received', 'docs/MASTER_SPECIFICATION.md', 1111, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.008', 'Invoices', 'docs/MASTER_SPECIFICATION.md', 1112, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.009', 'Payments', 'docs/MASTER_SPECIFICATION.md', 1113, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.010', 'Outstanding balances', 'docs/MASTER_SPECIFICATION.md', 1114, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.011', 'Recurring maintenance revenue', 'docs/MASTER_SPECIFICATION.md', 1115, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.012', 'Hosting revenue and expenses', 'docs/MASTER_SPECIFICATION.md', 1116, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.013', 'Third-party expenses', 'docs/MASTER_SPECIFICATION.md', 1117, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.014', 'Estimated labor', 'docs/MASTER_SPECIFICATION.md', 1118, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.015', 'Actual labor', 'docs/MASTER_SPECIFICATION.md', 1119, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.016', 'Contractor costs', 'docs/MASTER_SPECIFICATION.md', 1120, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.017', 'Estimated project margin', 'docs/MASTER_SPECIFICATION.md', 1121, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.018', 'Actual project margin', 'docs/MASTER_SPECIFICATION.md', 1122, 'SPEC-23', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.019', 'Support configurable milestone payments', 'docs/MASTER_SPECIFICATION.md', 1124, 'SPEC-23', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.020', '50% upon agreement', 'docs/MASTER_SPECIFICATION.md', 1128, 'SPEC-23', 'Example default', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.021', '25% upon working demonstration', 'docs/MASTER_SPECIFICATION.md', 1129, 'SPEC-23', 'Example default', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.022', '25% upon acceptance', 'docs/MASTER_SPECIFICATION.md', 1130, 'SPEC-23', 'Example default', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.023', 'Financial records must be auditable', 'docs/MASTER_SPECIFICATION.md', 1132, 'SPEC-23', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.024', 'Do not store raw payment card information', 'docs/MASTER_SPECIFICATION.md', 1136, 'SPEC-23', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.025', 'For the initial implementation, support manual invoice and payment verification if payment integrations are not yet configured', 'docs/MASTER_SPECIFICATION.md', 1140, 'SPEC-23', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-23.026', 'Do not attempt to replace a complete accounting platform', 'docs/MASTER_SPECIFICATION.md', 1142, 'SPEC-23', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.001', 'Create a formal delivery workflow', 'docs/MASTER_SPECIFICATION.md', 1146, 'SPEC-24', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.002', 'Production application URL', 'docs/MASTER_SPECIFICATION.md', 1150, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.003', 'Production version', 'docs/MASTER_SPECIFICATION.md', 1151, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.004', 'Deployment date', 'docs/MASTER_SPECIFICATION.md', 1152, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.005', 'Hosting arrangements', 'docs/MASTER_SPECIFICATION.md', 1153, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.006', 'Infrastructure ownership', 'docs/MASTER_SPECIFICATION.md', 1154, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.007', 'Application ownership', 'docs/MASTER_SPECIFICATION.md', 1155, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.008', 'Customer access', 'docs/MASTER_SPECIFICATION.md', 1156, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.009', 'User documentation', 'docs/MASTER_SPECIFICATION.md', 1157, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.010', 'Administrative documentation', 'docs/MASTER_SPECIFICATION.md', 1158, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.011', 'Training resources', 'docs/MASTER_SPECIFICATION.md', 1159, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.012', 'Backup procedures', 'docs/MASTER_SPECIFICATION.md', 1160, 'SPEC-24', 'Include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.013', 'Recovery procedures', 'docs/MASTER_SPECIFICATION.md', 1161, 'SPEC-24', 'Include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.014', 'Data export procedures', 'docs/MASTER_SPECIFICATION.md', 1162, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.015', 'Support instructions', 'docs/MASTER_SPECIFICATION.md', 1163, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.016', 'Warranty terms', 'docs/MASTER_SPECIFICATION.md', 1164, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.017', 'Maintenance agreement', 'docs/MASTER_SPECIFICATION.md', 1165, 'SPEC-24', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.018', 'Establish a production readiness gate', 'docs/MASTER_SPECIFICATION.md', 1167, 'SPEC-24', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.019', 'Approved scope implemented', 'docs/MASTER_SPECIFICATION.md', 1171, 'SPEC-24', 'Required checks should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.020', 'Required testing completed', 'docs/MASTER_SPECIFICATION.md', 1172, 'SPEC-24', 'Required checks should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.021', 'Security requirements satisfied', 'docs/MASTER_SPECIFICATION.md', 1173, 'SPEC-24', 'Required checks should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.022', 'Critical defects resolved', 'docs/MASTER_SPECIFICATION.md', 1174, 'SPEC-24', 'Required checks should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.023', 'Backup and recovery verified', 'docs/MASTER_SPECIFICATION.md', 1175, 'SPEC-24', 'Required checks should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.024', 'Customer acceptance recorded', 'docs/MASTER_SPECIFICATION.md', 1176, 'SPEC-24', 'Required checks should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.025', 'Commercial requirements satisfied', 'docs/MASTER_SPECIFICATION.md', 1177, 'SPEC-24', 'Required checks should include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-24.026', 'Deployment authorization recorded', 'docs/MASTER_SPECIFICATION.md', 1178, 'SPEC-24', 'Required checks should include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.001', 'After launch, the customer portal should transition into an ongoing application ownership and support experience', 'docs/MASTER_SPECIFICATION.md', 1182, 'SPEC-25', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.002', 'Production application access', 'docs/MASTER_SPECIFICATION.md', 1186, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.003', 'Current application version', 'docs/MASTER_SPECIFICATION.md', 1187, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.004', 'Release history', 'docs/MASTER_SPECIFICATION.md', 1188, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.005', 'Warranty start date', 'docs/MASTER_SPECIFICATION.md', 1189, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.006', 'Warranty expiration date', 'docs/MASTER_SPECIFICATION.md', 1190, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.007', 'Maintenance plan', 'docs/MASTER_SPECIFICATION.md', 1191, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.008', 'Maintenance renewal date', 'docs/MASTER_SPECIFICATION.md', 1192, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.009', 'Service hours allocated', 'docs/MASTER_SPECIFICATION.md', 1193, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.010', 'Service hours used', 'docs/MASTER_SPECIFICATION.md', 1194, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.011', 'Service hours remaining', 'docs/MASTER_SPECIFICATION.md', 1195, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.012', 'Support tickets', 'docs/MASTER_SPECIFICATION.md', 1196, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.013', 'Documentation', 'docs/MASTER_SPECIFICATION.md', 1197, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.014', 'Enhancement marketplace', 'docs/MASTER_SPECIFICATION.md', 1198, 'SPEC-25', 'Include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.015', '$750 annually', 'docs/MASTER_SPECIFICATION.md', 1206, 'SPEC-25', 'Standard Care', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.016', 'Six annual service hours', 'docs/MASTER_SPECIFICATION.md', 1207, 'SPEC-25', 'Standard Care', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.017', '$1,000 annually', 'docs/MASTER_SPECIFICATION.md', 1211, 'SPEC-25', 'Priority Care', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.018', 'Eight annual service hours', 'docs/MASTER_SPECIFICATION.md', 1212, 'SPEC-25', 'Priority Care', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.019', 'All terms must be configurable', 'docs/MASTER_SPECIFICATION.md', 1214, 'SPEC-25', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.020', 'Warranty defect', 'docs/MASTER_SPECIFICATION.md', 1218, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.021', 'Covered maintenance', 'docs/MASTER_SPECIFICATION.md', 1219, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.022', 'Billable enhancement', 'docs/MASTER_SPECIFICATION.md', 1220, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.023', 'Third-party issue', 'docs/MASTER_SPECIFICATION.md', 1221, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.024', 'Emergency support', 'docs/MASTER_SPECIFICATION.md', 1222, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.025', 'General inquiry', 'docs/MASTER_SPECIFICATION.md', 1223, 'SPEC-25', 'Support ticket classifications', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.026', 'Qualifying warranty work must not consume paid maintenance hours', 'docs/MASTER_SPECIFICATION.md', 1225, 'SPEC-25', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.027', 'Track time spent on support work', 'docs/MASTER_SPECIFICATION.md', 1227, 'SPEC-25', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-25.028', 'Notify internal personnel and customers before warranty expiration and maintenance renewal', 'docs/MASTER_SPECIFICATION.md', 1229, 'SPEC-25', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.001', 'The studio should not rebuild substantially identical applications from scratch', 'docs/MASTER_SPECIFICATION.md', 1235, 'SPEC-26', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.002', 'Authentication', 'docs/MASTER_SPECIFICATION.md', 1241, 'SPEC-26', 'Universal Core', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.003', 'Authorization', 'docs/MASTER_SPECIFICATION.md', 1242, 'SPEC-26', 'Universal Core', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.004', 'Permissions', 'docs/MASTER_SPECIFICATION.md', 1243, 'SPEC-26', 'Universal Core', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.005', 'Audit logging', 'docs/MASTER_SPECIFICATION.md', 1244, 'SPEC-26', 'Universal Core', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.006', 'Reporting', 'docs/MASTER_SPECIFICATION.md', 1245, 'SPEC-26', 'Universal Core', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.007', 'Notifications', 'docs/MASTER_SPECIFICATION.md', 1246, 'SPEC-26', 'Universal Core', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.008', 'File storage', 'docs/MASTER_SPECIFICATION.md', 1247, 'SPEC-26', 'Universal Core', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.009', 'Security controls', 'docs/MASTER_SPECIFICATION.md', 1248, 'SPEC-26', 'Universal Core', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.010', 'Integration interfaces', 'docs/MASTER_SPECIFICATION.md', 1249, 'SPEC-26', 'Universal Core', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.011', 'Common UI components', 'docs/MASTER_SPECIFICATION.md', 1250, 'SPEC-26', 'Universal Core', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.012', 'Industry-specific data models', 'docs/MASTER_SPECIFICATION.md', 1254, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.013', 'Standard workflows', 'docs/MASTER_SPECIFICATION.md', 1255, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.014', 'Standard application modules', 'docs/MASTER_SPECIFICATION.md', 1256, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.015', 'Industry questionnaires', 'docs/MASTER_SPECIFICATION.md', 1257, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.016', 'Standard requirements', 'docs/MASTER_SPECIFICATION.md', 1258, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.017', 'Integration adapters', 'docs/MASTER_SPECIFICATION.md', 1259, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.018', 'Pricing components', 'docs/MASTER_SPECIFICATION.md', 1260, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.019', 'Engineering prompts', 'docs/MASTER_SPECIFICATION.md', 1261, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.020', 'Acceptance test cases', 'docs/MASTER_SPECIFICATION.md', 1262, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.021', 'Documentation templates', 'docs/MASTER_SPECIFICATION.md', 1263, 'SPEC-26', 'Industry Blueprint', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.022', 'Customer branding', 'docs/MASTER_SPECIFICATION.md', 1267, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.023', 'Customer-specific business rules', 'docs/MASTER_SPECIFICATION.md', 1268, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.024', 'Selected modules', 'docs/MASTER_SPECIFICATION.md', 1269, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.025', 'Customer-specific integrations', 'docs/MASTER_SPECIFICATION.md', 1270, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.026', 'Customer-specific enhancements', 'docs/MASTER_SPECIFICATION.md', 1271, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.027', 'Deployment configuration', 'docs/MASTER_SPECIFICATION.md', 1272, 'SPEC-26', 'Customer Configuration', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.028', 'Blueprint creation', 'docs/MASTER_SPECIFICATION.md', 1276, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.029', 'Versioning', 'docs/MASTER_SPECIFICATION.md', 1277, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.030', 'Reusable module libraries', 'docs/MASTER_SPECIFICATION.md', 1278, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.031', 'Compatibility rules', 'docs/MASTER_SPECIFICATION.md', 1279, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.032', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 1280, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.033', 'Validation status', 'docs/MASTER_SPECIFICATION.md', 1281, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.034', 'Associated projects', 'docs/MASTER_SPECIFICATION.md', 1282, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.035', 'Deployment history', 'docs/MASTER_SPECIFICATION.md', 1283, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.036', 'Implementation documentation', 'docs/MASTER_SPECIFICATION.md', 1284, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.037', 'Upgrade paths', 'docs/MASTER_SPECIFICATION.md', 1285, 'SPEC-26', 'Customer Configuration / Create a blueprint management system supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.038', 'Do not blindly duplicate customer-specific codebases', 'docs/MASTER_SPECIFICATION.md', 1293, 'SPEC-26', 'Customer Configuration', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.039', 'Do not transfer confidential customer information, proprietary customer assets or customer data into another organization''s deployment', 'docs/MASTER_SPECIFICATION.md', 1295, 'SPEC-26', 'Customer Configuration', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-26.040', 'Maintain clear distinctions between reusable studio intellectual property and customer-owned assets', 'docs/MASTER_SPECIFICATION.md', 1297, 'SPEC-26', 'Customer Configuration', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.001', 'Create a configurable automation framework', 'docs/MASTER_SPECIFICATION.md', 1301, 'SPEC-27', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.002', 'Event triggers', 'docs/MASTER_SPECIFICATION.md', 1305, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.003', 'Conditions', 'docs/MASTER_SPECIFICATION.md', 1306, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.004', 'Actions', 'docs/MASTER_SPECIFICATION.md', 1307, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.005', 'Dependencies', 'docs/MASTER_SPECIFICATION.md', 1308, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.006', 'Delayed actions', 'docs/MASTER_SPECIFICATION.md', 1309, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.007', 'Reminders', 'docs/MASTER_SPECIFICATION.md', 1310, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.008', 'Escalations', 'docs/MASTER_SPECIFICATION.md', 1311, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.009', 'Approval requirements', 'docs/MASTER_SPECIFICATION.md', 1312, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.010', 'Retry behavior', 'docs/MASTER_SPECIFICATION.md', 1313, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.011', 'Failure reporting', 'docs/MASTER_SPECIFICATION.md', 1314, 'SPEC-27', 'Support', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.012', 'Audit history', 'docs/MASTER_SPECIFICATION.md', 1315, 'SPEC-27', 'Support', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.013', 'Lead created', 'docs/MASTER_SPECIFICATION.md', 1319, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.014', 'Portal invitation accepted', 'docs/MASTER_SPECIFICATION.md', 1320, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.015', 'Questionnaire published', 'docs/MASTER_SPECIFICATION.md', 1321, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.016', 'Questionnaire submitted', 'docs/MASTER_SPECIFICATION.md', 1322, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.017', 'Discovery meeting completed', 'docs/MASTER_SPECIFICATION.md', 1323, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.018', 'Requirement approved', 'docs/MASTER_SPECIFICATION.md', 1324, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.019', 'Proposal published', 'docs/MASTER_SPECIFICATION.md', 1325, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.020', 'Proposal accepted', 'docs/MASTER_SPECIFICATION.md', 1326, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.021', 'Agreement signed', 'docs/MASTER_SPECIFICATION.md', 1327, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.022', 'Deposit received', 'docs/MASTER_SPECIFICATION.md', 1328, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.023', 'Design uploaded', 'docs/MASTER_SPECIFICATION.md', 1329, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.024', 'Design approved', 'docs/MASTER_SPECIFICATION.md', 1330, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.025', 'Engineering task completed', 'docs/MASTER_SPECIFICATION.md', 1331, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.026', 'Customer feedback submitted', 'docs/MASTER_SPECIFICATION.md', 1332, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.027', 'Enhancement requested', 'docs/MASTER_SPECIFICATION.md', 1333, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.028', 'Change order approved', 'docs/MASTER_SPECIFICATION.md', 1334, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.029', 'Testing completed', 'docs/MASTER_SPECIFICATION.md', 1335, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.030', 'Customer acceptance recorded', 'docs/MASTER_SPECIFICATION.md', 1336, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.031', 'Production deployment completed', 'docs/MASTER_SPECIFICATION.md', 1337, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.032', 'Warranty nearing expiration', 'docs/MASTER_SPECIFICATION.md', 1338, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.033', 'Maintenance renewal approaching', 'docs/MASTER_SPECIFICATION.md', 1339, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.034', 'Project overdue', 'docs/MASTER_SPECIFICATION.md', 1340, 'SPEC-27', 'Example triggers', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.035', 'Create task', 'docs/MASTER_SPECIFICATION.md', 1344, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.036', 'Generate checklist', 'docs/MASTER_SPECIFICATION.md', 1345, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.037', 'Notify customer', 'docs/MASTER_SPECIFICATION.md', 1346, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.038', 'Notify internal personnel', 'docs/MASTER_SPECIFICATION.md', 1347, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.039', 'Request approval', 'docs/MASTER_SPECIFICATION.md', 1348, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.040', 'Request payment', 'docs/MASTER_SPECIFICATION.md', 1349, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.041', 'Generate draft requirements', 'docs/MASTER_SPECIFICATION.md', 1350, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.042', 'Generate draft proposal', 'docs/MASTER_SPECIFICATION.md', 1351, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.043', 'Update project milestone', 'docs/MASTER_SPECIFICATION.md', 1352, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.044', 'Schedule follow-up', 'docs/MASTER_SPECIFICATION.md', 1353, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.045', 'Unlock dependent work', 'docs/MASTER_SPECIFICATION.md', 1354, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.046', 'Escalate overdue obligation', 'docs/MASTER_SPECIFICATION.md', 1355, 'SPEC-27', 'Example actions', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.047', 'Every active opportunity and project should have a defined next action, responsible party and appropriate due date', 'docs/MASTER_SPECIFICATION.md', 1357, 'SPEC-27', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.048', 'Provide visibility into failed automations', 'docs/MASTER_SPECIFICATION.md', 1359, 'SPEC-27', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-27.049', 'Do not silently discard failed workflow events', 'docs/MASTER_SPECIFICATION.md', 1361, 'SPEC-27', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.001', 'Create a clean, simplified customer-facing navigation structure', 'docs/MASTER_SPECIFICATION.md', 1365, 'SPEC-28', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.002', 'Home', 'docs/MASTER_SPECIFICATION.md', 1369, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.003', 'My Project', 'docs/MASTER_SPECIFICATION.md', 1370, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.004', 'Business Profile', 'docs/MASTER_SPECIFICATION.md', 1371, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.005', 'Discovery', 'docs/MASTER_SPECIFICATION.md', 1372, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.006', 'Proposed Solution', 'docs/MASTER_SPECIFICATION.md', 1373, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.007', 'Enhancements', 'docs/MASTER_SPECIFICATION.md', 1374, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.008', 'Design Reviews', 'docs/MASTER_SPECIFICATION.md', 1375, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.009', 'Application Preview', 'docs/MASTER_SPECIFICATION.md', 1376, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.010', 'Agreements', 'docs/MASTER_SPECIFICATION.md', 1377, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.011', 'Billing', 'docs/MASTER_SPECIFICATION.md', 1378, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.012', 'Messages', 'docs/MASTER_SPECIFICATION.md', 1379, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.013', 'Documents', 'docs/MASTER_SPECIFICATION.md', 1380, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.014', 'Support', 'docs/MASTER_SPECIFICATION.md', 1381, 'SPEC-28', 'Suggested sections', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.015', 'The navigation should adapt to the customer''s lifecycle stage', 'docs/MASTER_SPECIFICATION.md', 1383, 'SPEC-28', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.016', 'Prospective customers should primarily see onboarding, questionnaires and consultation information', 'docs/MASTER_SPECIFICATION.md', 1385, 'SPEC-28', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.017', 'Active development customers should primarily see project progress, approvals, previews and enhancements', 'docs/MASTER_SPECIFICATION.md', 1387, 'SPEC-28', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-28.018', 'Post-launch customers should primarily see application access, documentation, support, maintenance and available enhancements', 'docs/MASTER_SPECIFICATION.md', 1389, 'SPEC-28', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.001', 'The application must feel like a mature, premium software platform', 'docs/MASTER_SPECIFICATION.md', 1393, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.002', 'Avoid generic AI-generated application aesthetics', 'docs/MASTER_SPECIFICATION.md', 1395, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.003', 'Excessive gradients', 'docs/MASTER_SPECIFICATION.md', 1399, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.004', 'Unnecessary glassmorphism', 'docs/MASTER_SPECIFICATION.md', 1400, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.005', 'Excessively rounded cards', 'docs/MASTER_SPECIFICATION.md', 1401, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.006', 'Decorative illustrations without purpose', 'docs/MASTER_SPECIFICATION.md', 1402, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.007', 'Generic landing-page layouts inside dashboards', 'docs/MASTER_SPECIFICATION.md', 1403, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.008', 'Inconsistent spacing', 'docs/MASTER_SPECIFICATION.md', 1404, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.009', 'Excessive visual noise', 'docs/MASTER_SPECIFICATION.md', 1405, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.010', 'Unnecessary animations', 'docs/MASTER_SPECIFICATION.md', 1406, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.011', 'Emoji-heavy interfaces', 'docs/MASTER_SPECIFICATION.md', 1407, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.012', 'Oversized dashboard components', 'docs/MASTER_SPECIFICATION.md', 1408, 'SPEC-29', 'Avoid', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.013', 'Strong typography', 'docs/MASTER_SPECIFICATION.md', 1412, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.014', 'Clear information hierarchy', 'docs/MASTER_SPECIFICATION.md', 1413, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.015', 'Restrained color palettes', 'docs/MASTER_SPECIFICATION.md', 1414, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.016', 'Consistent spacing', 'docs/MASTER_SPECIFICATION.md', 1415, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.017', 'Professional iconography', 'docs/MASTER_SPECIFICATION.md', 1416, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.018', 'High-quality data presentation', 'docs/MASTER_SPECIFICATION.md', 1417, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.019', 'Thoughtful empty states', 'docs/MASTER_SPECIFICATION.md', 1418, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.020', 'Clear action states', 'docs/MASTER_SPECIFICATION.md', 1419, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.021', 'Responsive layouts', 'docs/MASTER_SPECIFICATION.md', 1420, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.022', 'Accessible contrast', 'docs/MASTER_SPECIFICATION.md', 1421, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.023', 'Excellent mobile usability', 'docs/MASTER_SPECIFICATION.md', 1422, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.024', 'Desktop-first operational workspaces', 'docs/MASTER_SPECIFICATION.md', 1423, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.025', 'Mobile-friendly approval and customer experiences', 'docs/MASTER_SPECIFICATION.md', 1424, 'SPEC-29', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.026', 'The internal platform should feel like a sophisticated command center', 'docs/MASTER_SPECIFICATION.md', 1426, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.027', 'The customer portal should feel welcoming, polished, transparent and reassuring', 'docs/MASTER_SPECIFICATION.md', 1428, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.028', 'The project tracker should be visually distinctive and memorable without becoming gimmicky', 'docs/MASTER_SPECIFICATION.md', 1430, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.029', 'Create a reusable design system with typography, color, spacing, components, status indicators, forms, tables, navigation, dialogs and notification patterns', 'docs/MASTER_SPECIFICATION.md', 1432, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-29.030', 'Support configurable studio branding and customer-specific branding where appropriate', 'docs/MASTER_SPECIFICATION.md', 1434, 'SPEC-29', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.001', 'Before implementation, design a coherent relational information architecture', 'docs/MASTER_SPECIFICATION.md', 1438, 'SPEC-30', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.002', 'Users', 'docs/MASTER_SPECIFICATION.md', 1442, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.003', 'Organizations', 'docs/MASTER_SPECIFICATION.md', 1443, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.004', 'Organization memberships', 'docs/MASTER_SPECIFICATION.md', 1444, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.005', 'Contacts', 'docs/MASTER_SPECIFICATION.md', 1445, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.006', 'Opportunities', 'docs/MASTER_SPECIFICATION.md', 1446, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.007', 'Projects', 'docs/MASTER_SPECIFICATION.md', 1447, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.008', 'Project phases', 'docs/MASTER_SPECIFICATION.md', 1448, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.009', 'Milestones', 'docs/MASTER_SPECIFICATION.md', 1449, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.010', 'Tasks', 'docs/MASTER_SPECIFICATION.md', 1450, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.011', 'Task dependencies', 'docs/MASTER_SPECIFICATION.md', 1451, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.012', 'Questionnaire templates', 'docs/MASTER_SPECIFICATION.md', 1452, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.013', 'Questionnaire versions', 'docs/MASTER_SPECIFICATION.md', 1453, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.014', 'Questionnaire assignments', 'docs/MASTER_SPECIFICATION.md', 1454, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.015', 'Questionnaire responses', 'docs/MASTER_SPECIFICATION.md', 1455, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.016', 'Meetings', 'docs/MASTER_SPECIFICATION.md', 1456, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.017', 'Meeting decisions', 'docs/MASTER_SPECIFICATION.md', 1457, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.018', 'Data sources', 'docs/MASTER_SPECIFICATION.md', 1458, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.019', 'Integrations', 'docs/MASTER_SPECIFICATION.md', 1459, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.020', 'Requirements', 'docs/MASTER_SPECIFICATION.md', 1460, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.021', 'Requirement revisions', 'docs/MASTER_SPECIFICATION.md', 1461, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.022', 'Pricing components', 'docs/MASTER_SPECIFICATION.md', 1462, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.023', 'Proposals', 'docs/MASTER_SPECIFICATION.md', 1463, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.024', 'Proposal revisions', 'docs/MASTER_SPECIFICATION.md', 1464, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.025', 'Proposal line items', 'docs/MASTER_SPECIFICATION.md', 1465, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.026', 'Enhancements', 'docs/MASTER_SPECIFICATION.md', 1466, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.027', 'Enhancement requests', 'docs/MASTER_SPECIFICATION.md', 1467, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.028', 'Change orders', 'docs/MASTER_SPECIFICATION.md', 1468, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.029', 'Agreements', 'docs/MASTER_SPECIFICATION.md', 1469, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.030', 'Creative assets', 'docs/MASTER_SPECIFICATION.md', 1470, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.031', 'Asset revisions', 'docs/MASTER_SPECIFICATION.md', 1471, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.032', 'Approvals', 'docs/MASTER_SPECIFICATION.md', 1472, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.033', 'Engineering prompts', 'docs/MASTER_SPECIFICATION.md', 1473, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.034', 'Prompt revisions', 'docs/MASTER_SPECIFICATION.md', 1474, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.035', 'Engineering assignments', 'docs/MASTER_SPECIFICATION.md', 1475, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.036', 'Test cases', 'docs/MASTER_SPECIFICATION.md', 1476, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.037', 'Test results', 'docs/MASTER_SPECIFICATION.md', 1477, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.038', 'Defects', 'docs/MASTER_SPECIFICATION.md', 1478, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.039', 'Releases', 'docs/MASTER_SPECIFICATION.md', 1479, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.040', 'Deployments', 'docs/MASTER_SPECIFICATION.md', 1480, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.041', 'Invoices', 'docs/MASTER_SPECIFICATION.md', 1481, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.042', 'Payments', 'docs/MASTER_SPECIFICATION.md', 1482, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.043', 'Applications', 'docs/MASTER_SPECIFICATION.md', 1483, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.044', 'Warranties', 'docs/MASTER_SPECIFICATION.md', 1484, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.045', 'Maintenance agreements', 'docs/MASTER_SPECIFICATION.md', 1485, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.046', 'Service tickets', 'docs/MASTER_SPECIFICATION.md', 1486, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.047', 'Service time entries', 'docs/MASTER_SPECIFICATION.md', 1487, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.048', 'Blueprints', 'docs/MASTER_SPECIFICATION.md', 1488, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.049', 'Blueprint versions', 'docs/MASTER_SPECIFICATION.md', 1489, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.050', 'Reusable modules', 'docs/MASTER_SPECIFICATION.md', 1490, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.051', 'Automation rules', 'docs/MASTER_SPECIFICATION.md', 1491, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.052', 'Workflow events', 'docs/MASTER_SPECIFICATION.md', 1492, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.053', 'Notifications', 'docs/MASTER_SPECIFICATION.md', 1493, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.054', 'Activity records', 'docs/MASTER_SPECIFICATION.md', 1494, 'SPEC-30', 'At minimum, evaluate entities for', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.055', 'Audit records', 'docs/MASTER_SPECIFICATION.md', 1495, 'SPEC-30', 'At minimum, evaluate entities for', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.056', 'Avoid unnecessary duplication', 'docs/MASTER_SPECIFICATION.md', 1499, 'SPEC-30', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-30.057', 'Establish a reliable source of truth for commercial scope, project progress, financial status and customer approvals', 'docs/MASTER_SPECIFICATION.md', 1501, 'SPEC-30', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.001', 'Founder / Super Administrator', 'docs/MASTER_SPECIFICATION.md', 1507, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.002', 'Studio Administrator', 'docs/MASTER_SPECIFICATION.md', 1508, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.003', 'Sales Representative', 'docs/MASTER_SPECIFICATION.md', 1509, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.004', 'Project Manager', 'docs/MASTER_SPECIFICATION.md', 1510, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.005', 'Designer', 'docs/MASTER_SPECIFICATION.md', 1511, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.006', 'Engineer', 'docs/MASTER_SPECIFICATION.md', 1512, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.007', 'Quality Assurance', 'docs/MASTER_SPECIFICATION.md', 1513, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.008', 'Finance', 'docs/MASTER_SPECIFICATION.md', 1514, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.009', 'Support', 'docs/MASTER_SPECIFICATION.md', 1515, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.010', 'Contractor', 'docs/MASTER_SPECIFICATION.md', 1516, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.011', 'Customer Owner', 'docs/MASTER_SPECIFICATION.md', 1517, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.012', 'Customer Approver', 'docs/MASTER_SPECIFICATION.md', 1518, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.013', 'Customer Contributor', 'docs/MASTER_SPECIFICATION.md', 1519, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.014', 'Customer Viewer', 'docs/MASTER_SPECIFICATION.md', 1520, 'SPEC-31', 'Support configurable roles, initially including', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.015', 'Permissions must be enforced at the server and data layers', 'docs/MASTER_SPECIFICATION.md', 1522, 'SPEC-31', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.016', 'Customer users must only access authorized organization and project records', 'docs/MASTER_SPECIFICATION.md', 1524, 'SPEC-31', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.017', 'Contractors and engineers should only receive the project information necessary for their assigned work', 'docs/MASTER_SPECIFICATION.md', 1526, 'SPEC-31', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-31.018', 'Financial information and internal margins must be restricted appropriately', 'docs/MASTER_SPECIFICATION.md', 1528, 'SPEC-31', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.001', 'Do not attempt to implement this entire specification as a collection of disconnected mock screens', 'docs/MASTER_SPECIFICATION.md', 1532, 'SPEC-32', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.002', 'Build a functional application with persistent data, real relationships, working interactions and coherent workflows', 'docs/MASTER_SPECIFICATION.md', 1534, 'SPEC-32', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.003', 'Inspect the existing repository and environment, if one exists', 'docs/MASTER_SPECIFICATION.md', 1538, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.004', 'Determine the available technology stack', 'docs/MASTER_SPECIFICATION.md', 1539, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.005', 'Identify architectural constraints', 'docs/MASTER_SPECIFICATION.md', 1540, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.006', 'Evaluate appropriate database and hosting options', 'docs/MASTER_SPECIFICATION.md', 1541, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.007', 'Produce a proposed system architecture', 'docs/MASTER_SPECIFICATION.md', 1542, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.008', 'Produce a database relationship model', 'docs/MASTER_SPECIFICATION.md', 1543, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.009', 'Produce a security and authorization model', 'docs/MASTER_SPECIFICATION.md', 1544, 'SPEC-32', 'Before implementing', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.010', 'Produce an implementation roadmap', 'docs/MASTER_SPECIFICATION.md', 1545, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.011', 'Identify external integrations and dependencies', 'docs/MASTER_SPECIFICATION.md', 1546, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.012', 'Identify unresolved decisions and material risks', 'docs/MASTER_SPECIFICATION.md', 1547, 'SPEC-32', 'Before implementing', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.013', 'Do not silently select expensive infrastructure or services', 'docs/MASTER_SPECIFICATION.md', 1549, 'SPEC-32', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-32.014', 'Prioritize maintainability, portability, scalability, information integrity and security', 'docs/MASTER_SPECIFICATION.md', 1551, 'SPEC-32', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.001', 'V1 must establish a complete, functional customer delivery lifecycle', 'docs/MASTER_SPECIFICATION.md', 1557, 'SPEC-33', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.002', 'Authentication and authorization', 'docs/MASTER_SPECIFICATION.md', 1561, 'SPEC-33', 'Prioritize', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.003', 'Organization and contact management', 'docs/MASTER_SPECIFICATION.md', 1562, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.004', 'Sales pipeline', 'docs/MASTER_SPECIFICATION.md', 1563, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.005', 'Internal command center', 'docs/MASTER_SPECIFICATION.md', 1564, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.006', 'Customer portal', 'docs/MASTER_SPECIFICATION.md', 1565, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.007', 'Questionnaire builder', 'docs/MASTER_SPECIFICATION.md', 1566, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.008', 'Questionnaire publishing and responses', 'docs/MASTER_SPECIFICATION.md', 1567, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.009', 'Meeting management', 'docs/MASTER_SPECIFICATION.md', 1568, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.010', 'Data source registry', 'docs/MASTER_SPECIFICATION.md', 1569, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.011', 'Requirements register', 'docs/MASTER_SPECIFICATION.md', 1570, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.012', 'Pricing catalog', 'docs/MASTER_SPECIFICATION.md', 1571, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.013', 'Proposal builder', 'docs/MASTER_SPECIFICATION.md', 1572, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.014', 'Enhancement catalog', 'docs/MASTER_SPECIFICATION.md', 1573, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.015', 'Customer enhancement marketplace', 'docs/MASTER_SPECIFICATION.md', 1574, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.016', 'Enhancement request workflow', 'docs/MASTER_SPECIFICATION.md', 1575, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.017', 'Change order management', 'docs/MASTER_SPECIFICATION.md', 1576, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.018', 'Project phase tracking', 'docs/MASTER_SPECIFICATION.md', 1577, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.019', 'Mandatory completion gates', 'docs/MASTER_SPECIFICATION.md', 1578, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.020', 'Creative asset approvals', 'docs/MASTER_SPECIFICATION.md', 1579, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.021', 'Development checklists', 'docs/MASTER_SPECIFICATION.md', 1580, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.022', 'Prompt generation and export', 'docs/MASTER_SPECIFICATION.md', 1581, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.023', 'Testing and defect management', 'docs/MASTER_SPECIFICATION.md', 1582, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.024', 'Sandbox links', 'docs/MASTER_SPECIFICATION.md', 1583, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.025', 'Customer acceptance', 'docs/MASTER_SPECIFICATION.md', 1584, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.026', 'Manual financial tracking', 'docs/MASTER_SPECIFICATION.md', 1585, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.027', 'Agreement management', 'docs/MASTER_SPECIFICATION.md', 1586, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.028', 'Delivery workflow', 'docs/MASTER_SPECIFICATION.md', 1587, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.029', 'Warranty tracking', 'docs/MASTER_SPECIFICATION.md', 1588, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.030', 'Maintenance tracking', 'docs/MASTER_SPECIFICATION.md', 1589, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.031', 'Basic notifications', 'docs/MASTER_SPECIFICATION.md', 1590, 'SPEC-33', 'Prioritize', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.032', 'Audit history', 'docs/MASTER_SPECIFICATION.md', 1591, 'SPEC-33', 'Prioritize', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.033', 'Design future integration points without pretending unavailable integrations are functional', 'docs/MASTER_SPECIFICATION.md', 1595, 'SPEC-33', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.034', 'Advanced AI discovery analysis', 'docs/MASTER_SPECIFICATION.md', 1599, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.035', 'Automatic engineering agent dispatch', 'docs/MASTER_SPECIFICATION.md', 1600, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.036', 'Integrated electronic signatures', 'docs/MASTER_SPECIFICATION.md', 1601, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.037', 'Integrated payments', 'docs/MASTER_SPECIFICATION.md', 1602, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.038', 'Accounting synchronization', 'docs/MASTER_SPECIFICATION.md', 1603, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.039', 'Advanced profitability forecasting', 'docs/MASTER_SPECIFICATION.md', 1604, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.040', 'Automated blueprint deployment', 'docs/MASTER_SPECIFICATION.md', 1605, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.041', 'Automated testing integrations', 'docs/MASTER_SPECIFICATION.md', 1606, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-33.042', 'Advanced workflow configuration', 'docs/MASTER_SPECIFICATION.md', 1607, 'SPEC-33', 'Future development may include', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.001', 'Create a realistic demonstration organization for a fictional waste management company', 'docs/MASTER_SPECIFICATION.md', 1611, 'SPEC-34', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.002', 'Sales opportunity', 'docs/MASTER_SPECIFICATION.md', 1615, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.003', 'Completed discovery questionnaire', 'docs/MASTER_SPECIFICATION.md', 1616, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.004', 'Discovery meeting', 'docs/MASTER_SPECIFICATION.md', 1617, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.005', 'Identified operational problems', 'docs/MASTER_SPECIFICATION.md', 1618, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.006', 'Existing data sources', 'docs/MASTER_SPECIFICATION.md', 1619, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.007', 'Approved requirements', 'docs/MASTER_SPECIFICATION.md', 1620, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.008', '$7,500 example project', 'docs/MASTER_SPECIFICATION.md', 1621, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.009', 'Branding assets', 'docs/MASTER_SPECIFICATION.md', 1622, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.010', 'Design approvals', 'docs/MASTER_SPECIFICATION.md', 1623, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.011', 'Development checklist', 'docs/MASTER_SPECIFICATION.md', 1624, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.012', 'Project tracker', 'docs/MASTER_SPECIFICATION.md', 1625, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.013', 'Available enhancements', 'docs/MASTER_SPECIFICATION.md', 1626, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.014', 'Enhancement request', 'docs/MASTER_SPECIFICATION.md', 1627, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.015', 'Change order', 'docs/MASTER_SPECIFICATION.md', 1628, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.016', 'Sandbox preview', 'docs/MASTER_SPECIFICATION.md', 1629, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.017', 'Testing checklist', 'docs/MASTER_SPECIFICATION.md', 1630, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.018', 'Example invoices', 'docs/MASTER_SPECIFICATION.md', 1631, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.019', 'Warranty and maintenance records', 'docs/MASTER_SPECIFICATION.md', 1632, 'SPEC-34', 'Populate it with synthetic example data demonstrating', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.020', 'Provide demonstration states for different lifecycle phases', 'docs/MASTER_SPECIFICATION.md', 1634, 'SPEC-34', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-34.021', 'Do not represent fictional payments, integrations or approvals as real transactions', 'docs/MASTER_SPECIFICATION.md', 1638, 'SPEC-34', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.001', 'Its underlying data persists', 'docs/MASTER_SPECIFICATION.md', 1646, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.002', 'Its relationships are correctly established', 'docs/MASTER_SPECIFICATION.md', 1647, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.003', 'Its permissions are enforced', 'docs/MASTER_SPECIFICATION.md', 1648, 'SPEC-35', 'A feature is complete when', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.004', 'Its interactions function', 'docs/MASTER_SPECIFICATION.md', 1649, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.005', 'Its validation works', 'docs/MASTER_SPECIFICATION.md', 1650, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.006', 'Its error states are handled', 'docs/MASTER_SPECIFICATION.md', 1651, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.007', 'Its workflow effects are correct', 'docs/MASTER_SPECIFICATION.md', 1652, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.008', 'Its audit records are maintained where required', 'docs/MASTER_SPECIFICATION.md', 1653, 'SPEC-35', 'A feature is complete when', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.009', 'Its responsive layouts are verified', 'docs/MASTER_SPECIFICATION.md', 1654, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.010', 'Its relevant tests pass', 'docs/MASTER_SPECIFICATION.md', 1655, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.011', 'Its implementation is documented', 'docs/MASTER_SPECIFICATION.md', 1656, 'SPEC-35', 'A feature is complete when', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.012', 'Do not create decorative buttons that perform no action', 'docs/MASTER_SPECIFICATION.md', 1658, 'SPEC-35', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.013', 'Do not use placeholder functionality without clearly identifying it', 'docs/MASTER_SPECIFICATION.md', 1660, 'SPEC-35', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-35.014', 'Do not claim that testing has passed unless it has actually been executed', 'docs/MASTER_SPECIFICATION.md', 1662, 'SPEC-35', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.001', 'Architectural strengths', 'docs/MASTER_SPECIFICATION.md', 1670, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.002', 'Potential architectural weaknesses', 'docs/MASTER_SPECIFICATION.md', 1671, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.003', 'Missing dependencies', 'docs/MASTER_SPECIFICATION.md', 1672, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.004', 'Security risks', 'docs/MASTER_SPECIFICATION.md', 1673, 'SPEC-36', 'Identify', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.005', 'Information integrity risks', 'docs/MASTER_SPECIFICATION.md', 1674, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.006', 'Commercial workflow risks', 'docs/MASTER_SPECIFICATION.md', 1675, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.007', 'Opportunities to simplify implementation without sacrificing capability', 'docs/MASTER_SPECIFICATION.md', 1676, 'SPEC-36', 'Identify', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.008', 'Recommended architecture', 'docs/MASTER_SPECIFICATION.md', 1680, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.009', 'Technology stack recommendation and justification', 'docs/MASTER_SPECIFICATION.md', 1681, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.010', 'Database architecture', 'docs/MASTER_SPECIFICATION.md', 1682, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.011', 'Authorization model', 'docs/MASTER_SPECIFICATION.md', 1683, 'SPEC-36', 'Then provide', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.012', 'Application route and page inventory', 'docs/MASTER_SPECIFICATION.md', 1684, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.013', 'Module dependency map', 'docs/MASTER_SPECIFICATION.md', 1685, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.014', 'Project lifecycle state machine', 'docs/MASTER_SPECIFICATION.md', 1686, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.015', 'Automation architecture', 'docs/MASTER_SPECIFICATION.md', 1687, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.016', 'Implementation phases', 'docs/MASTER_SPECIFICATION.md', 1688, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.017', 'Acceptance criteria for each implementation phase', 'docs/MASTER_SPECIFICATION.md', 1689, 'SPEC-36', 'Then provide', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.018', 'Establish this specification as the authoritative product requirements document within the project repository', 'docs/MASTER_SPECIFICATION.md', 1691, 'SPEC-36', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.019', 'Create a persistent implementation checklist and decision log', 'docs/MASTER_SPECIFICATION.md', 1693, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.020', 'Work incrementally, verify each completed module, maintain documentation and report blockers transparently', 'docs/MASTER_SPECIFICATION.md', 1697, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.021', 'Do not unnecessarily stop for routine decisions. Exercise reasonable engineering judgment within the approved scope', 'docs/MASTER_SPECIFICATION.md', 1699, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.022', 'The objective is not to create an impressive-looking prototype', 'docs/MASTER_SPECIFICATION.md', 1703, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.023', 'The objective is to build the operational machinery of a real software development company capable of consistently acquiring customers, discovering business problems, developing solutions, generating revenue, delivering reliable software and maintaining long-term customer relationships', 'docs/MASTER_SPECIFICATION.md', 1705, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.024', 'Build Studio OS as though it will eventually support a professional software company with multiple employees, hundreds of customers and thousands of active projects', 'docs/MASTER_SPECIFICATION.md', 1707, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.025', 'Every requirement has an origin. Every task has an owner. Every approval has a record. Every project has a next action', 'docs/MASTER_SPECIFICATION.md', 1709, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.026', 'Treat this entire specification as the authoritative product vision. Preserve it in the repository as docs/MASTER_SPECIFICATION.md', 'docs/MASTER_SPECIFICATION.md', 1712, 'SPEC-36', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.027', 'Do not attempt to build all 36 sections in a single implementation pass', 'docs/MASTER_SPECIFICATION.md', 1713, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.028', 'Evaluate the complete specification and identify any architectural concerns, missing requirements or opportunities for improvement', 'docs/MASTER_SPECIFICATION.md', 1716, 'SPEC-36', 'First', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.029', 'Recommend a technology stack that prioritizes scalability, information integrity, security, affordability and portability', 'docs/MASTER_SPECIFICATION.md', 1717, 'SPEC-36', 'First', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.030', 'Establish the database architecture and module relationships', 'docs/MASTER_SPECIFICATION.md', 1718, 'SPEC-36', 'First', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.031', 'Create a comprehensive, persistent implementation checklist with unique task identifiers, dependencies and acceptance criteria', 'docs/MASTER_SPECIFICATION.md', 1719, 'SPEC-36', 'First', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.032', 'Establish a decision log to preserve approved architectural and commercial decisions across future sessions', 'docs/MASTER_SPECIFICATION.md', 1720, 'SPEC-36', 'First', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.033', 'Present your proposed implementation strategy for founder approval', 'docs/MASTER_SPECIFICATION.md', 1721, 'SPEC-36', 'First', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.034', 'I am a highly visual founder. I want to be able to review the rendered application throughout development, provide creative feedback and interact with functional previews. Establish a preview environment early rather than waiting until the backend is complete', 'docs/MASTER_SPECIFICATION.md', 1724, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.035', 'Do not sacrifice visual sophistication for functionality, or functionality for visual sophistication', 'docs/MASTER_SPECIFICATION.md', 1725, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.036', 'The long-term specification must remain intact even when individual features are deferred to later implementation phases', 'docs/MASTER_SPECIFICATION.md', 1726, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.037', 'Do not provision paid infrastructure or commit to consequential architectural decisions without my approval', 'docs/MASTER_SPECIFICATION.md', 1727, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'SPEC-36.038', 'For your initial response, focus on architecture, implementation strategy and any recommendations you have for improving this product. Do not begin writing application code until I approve the proposed foundation', 'docs/MASTER_SPECIFICATION.md', 1728, 'SPEC-36', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.001', 'Establish a thin but functional end-to-end customer lifecycle before extensively developing individual modules. Simplify the implementation, not the business process', 'docs/AMENDMENTS.md', 11, 'AMD-OW-001', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.002', 'Lead creation', 'docs/AMENDMENTS.md', 15, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.003', 'Customer invitation', 'docs/AMENDMENTS.md', 16, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.004', 'Customer profile', 'docs/AMENDMENTS.md', 17, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.005', 'Published discovery questionnaire', 'docs/AMENDMENTS.md', 18, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.006', 'Questionnaire completion', 'docs/AMENDMENTS.md', 19, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.007', 'Meeting notes and decisions', 'docs/AMENDMENTS.md', 20, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.008', 'Data source registry', 'docs/AMENDMENTS.md', 21, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.009', 'Requirements checklist', 'docs/AMENDMENTS.md', 22, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.010', 'Proposal generation', 'docs/AMENDMENTS.md', 23, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.011', 'Scope approval', 'docs/AMENDMENTS.md', 24, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.012', 'Agreement tracking', 'docs/AMENDMENTS.md', 25, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.013', 'Manual payment verification', 'docs/AMENDMENTS.md', 26, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.014', 'Customer project tracker', 'docs/AMENDMENTS.md', 27, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.015', 'Development checklist', 'docs/AMENDMENTS.md', 28, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.016', 'Prompt generation', 'docs/AMENDMENTS.md', 29, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.017', 'Screenshot and branding approvals', 'docs/AMENDMENTS.md', 30, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.018', 'Sandbox links', 'docs/AMENDMENTS.md', 31, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.019', 'Testing checklist', 'docs/AMENDMENTS.md', 32, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.020', 'Customer acceptance', 'docs/AMENDMENTS.md', 33, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.021', 'Delivery checklist', 'docs/AMENDMENTS.md', 34, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.022', 'Warranty tracking', 'docs/AMENDMENTS.md', 35, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.023', 'Maintenance tracking', 'docs/AMENDMENTS.md', 36, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-001.024', 'Basic support requests', 'docs/AMENDMENTS.md', 37, 'AMD-OW-001', 'The initial lifecycle supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.001', 'Centralized enhancement catalog', 'docs/AMENDMENTS.md', 43, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.002', 'Customer-facing descriptions', 'docs/AMENDMENTS.md', 44, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.003', 'Configurable pricing', 'docs/AMENDMENTS.md', 45, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.004', 'Selective publication', 'docs/AMENDMENTS.md', 46, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.005', 'Customer selection', 'docs/AMENDMENTS.md', 47, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.006', 'Enhancement request submission', 'docs/AMENDMENTS.md', 48, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.007', 'Internal feasibility review', 'docs/AMENDMENTS.md', 49, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.008', 'Revised proposal or change order', 'docs/AMENDMENTS.md', 50, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.009', 'Required commercial approval', 'docs/AMENDMENTS.md', 51, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.010', 'Manual deposit verification', 'docs/AMENDMENTS.md', 52, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-002.011', 'Development authorization', 'docs/AMENDMENTS.md', 53, 'AMD-OW-002', 'The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.001', 'Industry', 'docs/AMENDMENTS.md', 61, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.002', 'Blueprint version', 'docs/AMENDMENTS.md', 62, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.003', 'Associated repository', 'docs/AMENDMENTS.md', 63, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.004', 'Reusable modules', 'docs/AMENDMENTS.md', 64, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.005', 'Standard requirements', 'docs/AMENDMENTS.md', 65, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.006', 'Questionnaire templates', 'docs/AMENDMENTS.md', 66, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.007', 'Database schema references', 'docs/AMENDMENTS.md', 67, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.008', 'Implementation prompts', 'docs/AMENDMENTS.md', 68, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.009', 'Test suite references', 'docs/AMENDMENTS.md', 69, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.010', 'Standard pricing', 'docs/AMENDMENTS.md', 70, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.011', 'Estimated implementation hours', 'docs/AMENDMENTS.md', 71, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.012', 'Actual implementation hours', 'docs/AMENDMENTS.md', 72, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.013', 'Customer-specific configuration', 'docs/AMENDMENTS.md', 73, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.014', 'Known limitations', 'docs/AMENDMENTS.md', 74, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.015', 'Associated deployments', 'docs/AMENDMENTS.md', 75, 'AMD-OW-003', 'Lightweight blueprint records begin with the first engagement. Each record captures', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-003.016', 'Do not duplicate confidential customer data, proprietary customer assets or credentials across deployments', 'docs/AMENDMENTS.md', 77, 'AMD-OW-003', 'Rules', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.001', 'Cross-organization read, write and delete authorization tests', 'docs/AMENDMENTS.md', 83, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.002', 'Cross-organization relationship integrity constraints', 'docs/AMENDMENTS.md', 84, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.003', 'Explicit verification of server-side authorization and database policy enforcement', 'docs/AMENDMENTS.md', 85, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.004', 'Protection against accidental row-level security bypass through privileged service credentials', 'docs/AMENDMENTS.md', 86, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.005', 'Private file storage and restricted signed URL access', 'docs/AMENDMENTS.md', 87, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.006', 'File upload validation', 'docs/AMENDMENTS.md', 88, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.007', 'Mandatory MFA for studio staff and consequential financial approval actions', 'docs/AMENDMENTS.md', 89, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.008', 'Secure credential management', 'docs/AMENDMENTS.md', 90, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.009', 'Data retention and deletion policies', 'docs/AMENDMENTS.md', 91, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.010', 'Backup restoration testing', 'docs/AMENDMENTS.md', 92, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.011', 'Incident response documentation', 'docs/AMENDMENTS.md', 93, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.012', 'Strict separation of development, preview, staging and production data', 'docs/AMENDMENTS.md', 94, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.013', 'Audit-log redaction to prevent sensitive information and credentials from being duplicated into logs', 'docs/AMENDMENTS.md', 95, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-004.014', 'Reliable financial reconciliation and commercial revision handling', 'docs/AMENDMENTS.md', 96, 'AMD-OW-004', 'Security acceptance criteria include', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.001', 'Pipeline value', 'docs/AMENDMENTS.md', 104, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.002', 'Contracted revenue', 'docs/AMENDMENTS.md', 105, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.003', 'Deposits outstanding', 'docs/AMENDMENTS.md', 106, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.004', 'Accounts receivable', 'docs/AMENDMENTS.md', 107, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.005', 'Recurring maintenance revenue', 'docs/AMENDMENTS.md', 108, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.006', 'Hosting revenue and expenses', 'docs/AMENDMENTS.md', 109, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.007', 'Project profitability', 'docs/AMENDMENTS.md', 110, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.008', 'Upcoming financial obligations', 'docs/AMENDMENTS.md', 111, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-005.009', 'Available operating cash, where verified financial data is available', 'docs/AMENDMENTS.md', 112, 'AMD-OW-005', 'Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.001', 'Early deployed preview environments', 'docs/AMENDMENTS.md', 118, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.002', 'Branch-specific previews', 'docs/AMENDMENTS.md', 119, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.003', 'A visual component gallery', 'docs/AMENDMENTS.md', 120, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.004', 'Founder approval of the design system', 'docs/AMENDMENTS.md', 121, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.005', 'Functional desktop and mobile previews', 'docs/AMENDMENTS.md', 122, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.006', 'Incremental visual review', 'docs/AMENDMENTS.md', 123, 'AMD-OW-006', 'Preserve', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-006.007', 'Preview environments never expose production customer data', 'docs/AMENDMENTS.md', 125, 'AMD-OW-006', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.001', 'Implementation fees', 'docs/AMENDMENTS.md', 131, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.002', 'Software usage licenses', 'docs/AMENDMENTS.md', 132, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.003', 'Hosting agreements', 'docs/AMENDMENTS.md', 133, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.004', 'Maintenance agreements', 'docs/AMENDMENTS.md', 134, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.005', 'Customer-owned data, branding and content', 'docs/AMENDMENTS.md', 135, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.006', 'Third-party software and licensing obligations', 'docs/AMENDMENTS.md', 136, 'AMD-OW-007', 'Studio intellectual property remains owned by the studio. Clearly distinguish', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-OW-007.007', 'Commercial terms for maintenance hours, warranty coverage, hosting responsibilities, renewal, cancellation, data export and customer handover are configurable. Generated agreements are never represented as attorney-approved', 'docs/AMENDMENTS.md', 138, 'AMD-OW-007', 'Rules', 'rule', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.001', 'First-release scope approved in principle; 6–8 weeks is a target, not a fixed schedule. Security, integrity and architectural quality are not traded for the date', 'docs/AMENDMENTS.md', 148, 'AMD-FD-001', 'Rules', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.002', 'Founder involvement hours are tracked separately from engineering effort', 'docs/AMENDMENTS.md', 149, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.003', 'Customer acquisition may begin before Studio OS is complete', 'docs/AMENDMENTS.md', 150, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.004', 'Founder time allocation (adjustable): Studio OS 50%, Vigilem 30%, sales and customer acquisition 20%. UnitID and AreaID are not paused indefinitely', 'docs/AMENDMENTS.md', 151, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.005', 'Repository: private studio-os under the natethomasltd-cloud GitHub account, independent of Vigilem and Clearbook, movable to a company organization later', 'docs/AMENDMENTS.md', 152, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.006', 'Customer authentication: full MFA or a secure step-up mechanism for proposal acceptance, change orders and financial commitments; ordinary portal use does not require repeated authentication; MFA mandatory for studio staff', 'docs/AMENDMENTS.md', 153, 'AMD-FD-001', 'Rules', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.007', 'Customer application hosting: studio-managed by default, customer-managed when appropriate, billed separately from maintenance, environments isolated, ownership, access, cancellation, export and handover terms set before the first contract', 'docs/AMENDMENTS.md', 154, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FD-001.008', 'Branding: studio name and domain undecided; implement configurable organization branding, logos, portal identity, email sender and domain settings; nothing hardcoded; studio identity independent of Vigilem', 'docs/AMENDMENTS.md', 155, 'AMD-FD-001', 'Rules', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.001', 'Product Development navigation item in the Command Center', 'docs/AMENDMENTS.md', 165, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.002', 'Internal software products supported independently of commercial customer engagements', 'docs/AMENDMENTS.md', 166, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.003', 'Studio OS is the initial internal product', 'docs/AMENDMENTS.md', 167, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.004', 'Reuse the requirements, task, checklist, prompt generation, quality assurance, approval, attachment and release-management engines; no redundant systems for internal and external development', 'docs/AMENDMENTS.md', 168, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.005', 'Internal products never require customer records, proposals, invoices, deposits or commercial agreements to progress', 'docs/AMENDMENTS.md', 169, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.006', 'Internal development records never appear in customer portals', 'docs/AMENDMENTS.md', 170, 'AMD-FA-001', 'Internal product management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.007', 'Import the complete master specification and approved amendments into a structured backlog; every original requirement represented', 'docs/AMENDMENTS.md', 174, 'AMD-FA-001', 'Master development backlog', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.008', 'Reconcile the backlog against implemented functionality and verified test evidence', 'docs/AMENDMENTS.md', 175, 'AMD-FA-001', 'Master development backlog', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.009', 'Include all incomplete, simplified, deferred and partially implemented capabilities', 'docs/AMENDMENTS.md', 176, 'AMD-FA-001', 'Master development backlog', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.010', 'Conditional questionnaire logic', 'docs/AMENDMENTS.md', 180, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.011', 'Industry-specific questionnaire templates', 'docs/AMENDMENTS.md', 181, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.012', 'Meeting scheduling, agendas, notes and decisions', 'docs/AMENDMENTS.md', 182, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.013', 'AI-generated discovery briefings', 'docs/AMENDMENTS.md', 183, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.014', 'Lead follow-up reminders', 'docs/AMENDMENTS.md', 184, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.015', 'Upsell identification', 'docs/AMENDMENTS.md', 185, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.016', 'Customer ROI calculators', 'docs/AMENDMENTS.md', 186, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.017', 'Project profitability calculations', 'docs/AMENDMENTS.md', 187, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.018', 'Estimated versus actual labor costs', 'docs/AMENDMENTS.md', 188, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.019', 'Discount authorization', 'docs/AMENDMENTS.md', 189, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.020', 'Recurring revenue projections', 'docs/AMENDMENTS.md', 190, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.021', 'Hosting agreements and billing', 'docs/AMENDMENTS.md', 191, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.022', 'Proposal and invoice PDF generation', 'docs/AMENDMENTS.md', 192, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.023', 'Advanced payment milestone management', 'docs/AMENDMENTS.md', 193, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.024', 'Task dependencies and lifecycle gates', 'docs/AMENDMENTS.md', 194, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.025', 'Requirements-to-test traceability', 'docs/AMENDMENTS.md', 195, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.026', 'Prompt revision history', 'docs/AMENDMENTS.md', 196, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.027', 'Engineering assignment management', 'docs/AMENDMENTS.md', 197, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.028', 'GitHub repository and branch references', 'docs/AMENDMENTS.md', 198, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.029', 'Development evidence', 'docs/AMENDMENTS.md', 199, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.030', 'Defect management', 'docs/AMENDMENTS.md', 200, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.031', 'Time tracking', 'docs/AMENDMENTS.md', 201, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.032', 'Customer document libraries', 'docs/AMENDMENTS.md', 202, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.033', 'Notification center and email notifications', 'docs/AMENDMENTS.md', 203, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.034', 'Meeting requests', 'docs/AMENDMENTS.md', 204, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.035', 'Revision-specific approval history', 'docs/AMENDMENTS.md', 205, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.036', 'Post-launch application dashboards', 'docs/AMENDMENTS.md', 206, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.037', 'Company-wide calendar', 'docs/AMENDMENTS.md', 207, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.038', 'Centralized action center', 'docs/AMENDMENTS.md', 208, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.039', 'Employee and contractor management', 'docs/AMENDMENTS.md', 209, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.040', 'Workload and capacity planning', 'docs/AMENDMENTS.md', 210, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.041', 'Business expense tracking', 'docs/AMENDMENTS.md', 211, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.042', 'Maintenance renewal reminders', 'docs/AMENDMENTS.md', 212, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.043', 'Maintenance hour consumption', 'docs/AMENDMENTS.md', 213, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.044', 'Warranty and billable work classification', 'docs/AMENDMENTS.md', 214, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.045', 'Configurable studio branding', 'docs/AMENDMENTS.md', 215, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.046', 'Standard lifecycle automations', 'docs/AMENDMENTS.md', 216, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.047', 'Reusable blueprint creation and engagement initialization', 'docs/AMENDMENTS.md', 217, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.048', 'Advanced automation configuration', 'docs/AMENDMENTS.md', 218, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.049', 'Payment processing integrations', 'docs/AMENDMENTS.md', 219, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.050', 'Electronic signature integrations', 'docs/AMENDMENTS.md', 220, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.051', 'AI engineering agent dispatch', 'docs/AMENDMENTS.md', 221, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.052', 'Automated deployment and blueprint replication', 'docs/AMENDMENTS.md', 222, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.053', 'Accounting integrations', 'docs/AMENDMENTS.md', 223, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.054', 'Advanced financial forecasting', 'docs/AMENDMENTS.md', 224, 'AMD-FA-001', 'Master development backlog / Supplementary backlog items (supplements, does not replace, the master specification)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.055', 'Unique task ID', 'docs/AMENDMENTS.md', 230, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.056', 'Product and module', 'docs/AMENDMENTS.md', 231, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.057', 'Title and description', 'docs/AMENDMENTS.md', 232, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.058', 'Original requirement reference', 'docs/AMENDMENTS.md', 233, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.059', 'Business justification', 'docs/AMENDMENTS.md', 234, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.060', 'Priority', 'docs/AMENDMENTS.md', 235, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.061', 'Estimated effort', 'docs/AMENDMENTS.md', 236, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.062', 'Actual effort', 'docs/AMENDMENTS.md', 237, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.063', 'Dependencies', 'docs/AMENDMENTS.md', 238, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.064', 'Implementation requirements', 'docs/AMENDMENTS.md', 239, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.065', 'Acceptance criteria', 'docs/AMENDMENTS.md', 240, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.066', 'Security and data integrity considerations', 'docs/AMENDMENTS.md', 241, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.067', 'Assigned developer or AI agent', 'docs/AMENDMENTS.md', 242, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.068', 'Repository, branch, commit and pull request references', 'docs/AMENDMENTS.md', 243, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.069', 'Generated development prompts and revision history', 'docs/AMENDMENTS.md', 244, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.070', 'Screenshots, attachments and preview links', 'docs/AMENDMENTS.md', 245, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.071', 'Test evidence', 'docs/AMENDMENTS.md', 246, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.072', 'Founder approval', 'docs/AMENDMENTS.md', 247, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.073', 'Target release', 'docs/AMENDMENTS.md', 248, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.074', 'Actual release', 'docs/AMENDMENTS.md', 249, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.075', 'Status and activity history', 'docs/AMENDMENTS.md', 250, 'AMD-FA-001', 'Development task records / Each development item supports', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.076', 'The founder selects available time: 15 minutes, 30 minutes, 1 hour, 2 hours, 4 hours, or a custom duration', 'docs/AMENDMENTS.md', 256, 'AMD-FA-001', 'Available Time', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.077', 'Recommend tasks by estimated effort, priority, dependency readiness, business impact and current status', 'docs/AMENDMENTS.md', 257, 'AMD-FA-001', 'Available Time', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.078', 'Never recommend blocked tasks as immediately actionable', 'docs/AMENDMENTS.md', 258, 'AMD-FA-001', 'Available Time', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.079', 'Distinguish estimated AI engineering effort from estimated founder involvement', 'docs/AMENDMENTS.md', 259, 'AMD-FA-001', 'Available Time', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.080', 'Open a recommended task and generate a development prompt directly from it', 'docs/AMENDMENTS.md', 260, 'AMD-FA-001', 'Available Time', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.081', 'Task requirements', 'docs/AMENDMENTS.md', 266, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.082', 'Original specification references', 'docs/AMENDMENTS.md', 267, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.083', 'Current architectural standards', 'docs/AMENDMENTS.md', 268, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.084', 'Relevant database and component contracts', 'docs/AMENDMENTS.md', 269, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.085', 'Dependencies', 'docs/AMENDMENTS.md', 270, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.086', 'Existing implementation context', 'docs/AMENDMENTS.md', 271, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.087', 'Security requirements', 'docs/AMENDMENTS.md', 272, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.088', 'Acceptance criteria', 'docs/AMENDMENTS.md', 273, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.089', 'Testing expectations', 'docs/AMENDMENTS.md', 274, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.090', 'Documentation requirements', 'docs/AMENDMENTS.md', 275, 'AMD-FA-001', 'Development prompt generation / Prompts are built from', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.091', 'Product versions, release milestones, changelogs, completed features, known limitations, defects and deployment records', 'docs/AMENDMENTS.md', 281, 'AMD-FA-001', 'Release management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.092', 'A feature is never marked released because an agent reports completion; it needs implementation evidence, applicable tests, founder acceptance and deployment verification', 'docs/AMENDMENTS.md', 282, 'AMD-FA-001', 'Release management', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.093', 'Viewing the complete development backlog', 'docs/AMENDMENTS.md', 286, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.094', 'Creating and editing development tasks', 'docs/AMENDMENTS.md', 287, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.095', 'Prioritizing and filtering tasks', 'docs/AMENDMENTS.md', 288, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.096', 'Recording dependencies and estimated effort', 'docs/AMENDMENTS.md', 289, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.097', 'Generating development prompts', 'docs/AMENDMENTS.md', 290, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.098', 'Recording implementation evidence', 'docs/AMENDMENTS.md', 291, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.099', 'Updating task status', 'docs/AMENDMENTS.md', 292, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-001.100', 'Tracking releases', 'docs/AMENDMENTS.md', 293, 'AMD-FA-001', 'Minimum for the first release of this workspace', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.001', 'Founder directives and approved decisions', 'docs/AMENDMENTS.md', 303, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.002', 'Company strategy and operating procedures', 'docs/AMENDMENTS.md', 304, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.003', 'Product specifications', 'docs/AMENDMENTS.md', 305, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.004', 'Architectural standards', 'docs/AMENDMENTS.md', 306, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.005', 'Security and information integrity requirements', 'docs/AMENDMENTS.md', 307, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.006', 'Brand identities and creative direction', 'docs/AMENDMENTS.md', 308, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.007', 'Commercial and pricing standards', 'docs/AMENDMENTS.md', 309, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.008', 'AI agent roles and instructions', 'docs/AMENDMENTS.md', 310, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.009', 'Development history', 'docs/AMENDMENTS.md', 311, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.010', 'Technical documentation', 'docs/AMENDMENTS.md', 312, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.011', 'Relevant conversation summaries and imported documents', 'docs/AMENDMENTS.md', 313, 'AMD-FA-002', 'Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.012', 'Knowledge records support product association, category, source, revision history, approval status, access permissions and sensitivity classification. Authoritative approved information is distinguished from AI-generated recommendations and unapproved drafts. ChatGPT memory and Claude conversation history are not assumed reachable through an API; authoritative context is imported and maintained manually at first', 'docs/AMENDMENTS.md', 315, 'AMD-FA-002', 'Studio Knowledge Core', 'rule', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.013', 'Every development task has a Generate Assignment action', 'docs/AMENDMENTS.md', 319, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.014', 'Recipients: OVERWATCH / ChatGPT (strategic review, requirements refinement, prompt preparation), Claude Code (architecture and implementation), Codex (engineering, independent review, testing and verification), custom agent', 'docs/AMENDMENTS.md', 320, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.015', 'Assignments are built from the task, relevant knowledge records, product specifications, founder decisions, architectural standards, dependencies, implementation history and acceptance criteria', 'docs/AMENDMENTS.md', 321, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.016', 'The founder inspects, includes or excludes context before export', 'docs/AMENDMENTS.md', 322, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.017', 'Copy and export the complete assignment', 'docs/AMENDMENTS.md', 323, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.018', 'Generated assignments and their context revisions are preserved for traceability', 'docs/AMENDMENTS.md', 324, 'AMD-FA-002', 'Context-aware assignment generation', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.019', 'Provider-independent interfaces for future AI connectivity', 'docs/AMENDMENTS.md', 328, 'AMD-FA-002', 'AI integration architecture', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.020', 'Future integrations: OpenAI API, Anthropic API, GitHub API, supported agent execution interfaces, Model Context Protocol (MCP)', 'docs/AMENDMENTS.md', 329, 'AMD-FA-002', 'AI integration architecture', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.021', 'Designed for future authenticated MCP access so authorized tools may retrieve product context, read development tasks, submit implementation evidence and propose task updates', 'docs/AMENDMENTS.md', 330, 'AMD-FA-002', 'AI integration architecture', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.022', 'No unsupported integration is implemented or implied; API access is not equivalent to access to existing ChatGPT or Claude subscriptions or conversation histories', 'docs/AMENDMENTS.md', 331, 'AMD-FA-002', 'AI integration architecture', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.023', 'Knowledge record creation and management', 'docs/AMENDMENTS.md', 335, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.024', 'Product-specific context association', 'docs/AMENDMENTS.md', 336, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.025', 'Development task context selection', 'docs/AMENDMENTS.md', 337, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.026', 'Recipient-specific prompt templates', 'docs/AMENDMENTS.md', 338, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.027', 'Context-aware prompt generation', 'docs/AMENDMENTS.md', 339, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.028', 'Copy and export functionality', 'docs/AMENDMENTS.md', 340, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.029', 'Manual submission of agent results', 'docs/AMENDMENTS.md', 341, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.030', 'Assignment history and implementation evidence', 'docs/AMENDMENTS.md', 342, 'AMD-FA-002', 'First-release requirements for this amendment', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.031', 'Never expose secrets, credentials, unrelated customer information or confidential records to AI providers without appropriate authorization', 'docs/AMENDMENTS.md', 348, 'AMD-FA-002', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.032', 'External AI access is scoped, authenticated, auditable and revocable', 'docs/AMENDMENTS.md', 349, 'AMD-FA-002', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-002.033', 'AI agents may propose changes and submit evidence but never independently authorize financial commitments, production releases or consequential founder decisions', 'docs/AMENDMENTS.md', 350, 'AMD-FA-002', 'Security', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.001', 'Embedded conversational interfaces for OVERWATCH, Claude, Codex and future agents', 'docs/AMENDMENTS.md', 358, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.002', 'Persistent, product-specific conversation threads', 'docs/AMENDMENTS.md', 359, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.003', 'Shared access to authorized Studio Knowledge Core records', 'docs/AMENDMENTS.md', 360, 'AMD-FA-003', 'Intended capabilities', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.004', 'Context-aware development discussions', 'docs/AMENDMENTS.md', 361, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.005', 'Multi-agent conversations and architectural reviews', 'docs/AMENDMENTS.md', 362, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.006', 'Agent-to-agent assignment handoffs', 'docs/AMENDMENTS.md', 363, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.007', 'Conversion of conversations into proposed requirements, tasks and founder decisions', 'docs/AMENDMENTS.md', 364, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.008', 'Development assignment generation and dispatch', 'docs/AMENDMENTS.md', 365, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.009', 'Implementation progress and evidence ingestion', 'docs/AMENDMENTS.md', 366, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.010', 'Founder approval queues', 'docs/AMENDMENTS.md', 367, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.011', 'AI usage, token consumption and cost monitoring', 'docs/AMENDMENTS.md', 368, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.012', 'Configurable spending limits', 'docs/AMENDMENTS.md', 369, 'AMD-FA-003', 'Intended capabilities', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.013', 'Agent activity and audit history', 'docs/AMENDMENTS.md', 370, 'AMD-FA-003', 'Intended capabilities', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.014', 'Provider-independent AI integration through supported APIs, SDKs and Model Context Protocol interfaces', 'docs/AMENDMENTS.md', 374, 'AMD-FA-003', 'Architectural direction', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.015', 'Studio OS owns conversation records, agent definitions, knowledge, tasks, decisions and operational history; providers are replaceable without losing authoritative company information', 'docs/AMENDMENTS.md', 375, 'AMD-FA-003', 'Architectural direction', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.016', 'Conversational intelligence is separate from engineering execution; a model''s reply is not a completed engineering assignment', 'docs/AMENDMENTS.md', 376, 'AMD-FA-003', 'Architectural direction', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.017', 'Agents receive explicitly scoped permissions and relevant project context', 'docs/AMENDMENTS.md', 377, 'AMD-FA-003', 'Architectural direction', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.018', 'AI-proposed actions are structured records reviewed and approved before execution', 'docs/AMENDMENTS.md', 378, 'AMD-FA-003', 'Architectural direction', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.019', 'Native OpenAI conversational integration', 'docs/AMENDMENTS.md', 382, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.020', 'Native Anthropic conversational integration', 'docs/AMENDMENTS.md', 383, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.021', 'Persistent AI conversation management', 'docs/AMENDMENTS.md', 384, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.022', 'Shared product knowledge retrieval', 'docs/AMENDMENTS.md', 385, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.023', 'Agent role and instruction management', 'docs/AMENDMENTS.md', 386, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.024', 'Multi-agent conversation orchestration', 'docs/AMENDMENTS.md', 387, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.025', 'Authenticated MCP server', 'docs/AMENDMENTS.md', 388, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', true from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.026', 'GitHub integration', 'docs/AMENDMENTS.md', 389, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.027', 'Engineering agent dispatch', 'docs/AMENDMENTS.md', 390, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.028', 'Agent execution monitoring', 'docs/AMENDMENTS.md', 391, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.029', 'Structured action proposals and founder approvals', 'docs/AMENDMENTS.md', 392, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-003.030', 'AI cost tracking and budget enforcement', 'docs/AMENDMENTS.md', 393, 'AMD-FA-003', 'Backlog items (not in the first release)', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.001', 'Command Center dark by default: navigation #101720, workspace #151C25, surfaces #202A36, borders #303D4C, accent #739AC1, primary text #F1F5F9, secondary text #9DAEBF', 'docs/AMENDMENTS.md', 403, 'AMD-FA-004', 'Visual language', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.002', 'Client Portal light by default: navigation #FFFFFF, workspace #F3F5F8, surfaces #FFFFFF, borders #E0E6EC, accent #416D98, primary text #203B56, secondary text #68798A', 'docs/AMENDMENTS.md', 404, 'AMD-FA-004', 'Visual language', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.003', 'Inter for primary typography; Manrope for display typography', 'docs/AMENDMENTS.md', 405, 'AMD-FA-004', 'Visual language', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.004', 'Lucide iconography, restrained radii, subtle borders, minimal shadows', 'docs/AMENDMENTS.md', 406, 'AMD-FA-004', 'Visual language', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.005', 'No excessive gradients, glassmorphism, neon accents or oversized decoration; a visual identity independent of Vigilem Systems', 'docs/AMENDMENTS.md', 407, 'AMD-FA-004', 'Visual language', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.006', 'Metric cells', 'docs/AMENDMENTS.md', 411, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.007', 'Product cards', 'docs/AMENDMENTS.md', 412, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.008', 'Project cards', 'docs/AMENDMENTS.md', 413, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.009', 'Action center cells', 'docs/AMENDMENTS.md', 414, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.010', 'Progress rings', 'docs/AMENDMENTS.md', 415, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.011', 'Progress bars', 'docs/AMENDMENTS.md', 416, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.012', 'Release timelines', 'docs/AMENDMENTS.md', 417, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.013', 'Milestone trackers', 'docs/AMENDMENTS.md', 418, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.014', 'Dependency visualizations', 'docs/AMENDMENTS.md', 419, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.015', 'Status distribution charts', 'docs/AMENDMENTS.md', 420, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.016', 'Activity feeds', 'docs/AMENDMENTS.md', 421, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.017', 'Approval queues', 'docs/AMENDMENTS.md', 422, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.018', 'Agent status cards', 'docs/AMENDMENTS.md', 423, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.019', 'Financial summary cells', 'docs/AMENDMENTS.md', 424, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.020', 'Calendar and upcoming event cells', 'docs/AMENDMENTS.md', 425, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.021', 'Document and knowledge cards', 'docs/AMENDMENTS.md', 426, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.022', 'Quick-action panels', 'docs/AMENDMENTS.md', 427, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.023', 'Expandable detail panels', 'docs/AMENDMENTS.md', 428, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.024', 'Empty states', 'docs/AMENDMENTS.md', 429, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.025', 'Blocker and exception indicators', 'docs/AMENDMENTS.md', 430, 'AMD-FA-004', 'Component library', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.026', 'Command Center cells: active products and releases, development progress, requirements and backlog summaries, founder action center, Available Time, blocked work, upcoming milestones, recent activity, AI and assignment activity; reserved space for future commercial cells without fabricated data', 'docs/AMENDMENTS.md', 434, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.027', 'Product Development workspace: product identity, current release, progress, module cards, requirements coverage, review and testing status, dependencies, release roadmap, recent activity, recommended next actions; card, board and list views', 'docs/AMENDMENTS.md', 435, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.028', 'Task detail as a visual workspace with contextual editing per cell', 'docs/AMENDMENTS.md', 436, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.029', 'Available Time as a signature feature: prominent time selection, a recommended next action with its reasons, impact, founder and engineering time, dependencies and what it unblocks', 'docs/AMENDMENTS.md', 437, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.030', 'Propose provisional time estimates in bulk, clearly identified as provisional and correctable by the founder', 'docs/AMENDMENTS.md', 438, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.031', 'Assignment builder with recipient cards, context-selection cells, preview, revision history, export and evidence submission, prepared for future native AI integration', 'docs/AMENDMENTS.md', 439, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.032', 'Knowledge Core as a categorized visual library with search and filtering', 'docs/AMENDMENTS.md', 440, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.033', 'Responsive desktop and mobile layouts', 'docs/AMENDMENTS.md', 441, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, 'AMD-FA-004.034', 'Dashboard layouts designed so future customization, cell rearrangement and per-user workspace preferences need no architectural rework. Full drag-and-drop customization is not required yet', 'docs/AMENDMENTS.md', 442, 'AMD-FA-004', 'Screens', 'item', false from _ws on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0001', 'Business model', 'Executive overview: rules', 'SPEC-1 Executive overview', 2, 'ready', false, '796440cc',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0001' and r.ref = any (array['SPEC-1.001','SPEC-1.008','SPEC-1.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0002', 'Business model', 'Executive overview: The company''s commercial model consists of', 'SPEC-1 Executive overview', 2, 'ready', false, '1254aabc',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0002' and r.ref = any (array['SPEC-1.002','SPEC-1.003','SPEC-1.004','SPEC-1.005','SPEC-1.006','SPEC-1.007']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0003', 'Principles', 'Product philosophy: Think of the following concepts combined', 'SPEC-2 Product philosophy', 2, 'ready', false, '39443290',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0003' and r.ref = any (array['SPEC-2.001','SPEC-2.002','SPEC-2.003','SPEC-2.004','SPEC-2.005','SPEC-2.006','SPEC-2.007']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0004', 'Principles', 'Product philosophy: rules', 'SPEC-2 Product philosophy', 2, 'ready', false, '5b24f4db',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0004' and r.ref = any (array['SPEC-2.008','SPEC-2.009','SPEC-2.010']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0005', 'Platform', 'Architectural priorities: Scalability', 'SPEC-3 Architectural priorities', 1, 'backlog', false, '8085d828',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 9 requirement(s) from SPEC-3 Architectural priorities.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0005' and r.ref = any (array['SPEC-3.001','SPEC-3.002','SPEC-3.003','SPEC-3.004','SPEC-3.005','SPEC-3.006','SPEC-3.007','SPEC-3.008','SPEC-3.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0006', 'Platform', 'Architectural priorities: Information integrity', 'SPEC-3 Architectural priorities', 1, 'backlog', true, 'd226cde3',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 10 requirement(s) from SPEC-3 Architectural priorities.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0006' and r.ref = any (array['SPEC-3.010','SPEC-3.011','SPEC-3.012','SPEC-3.013','SPEC-3.014','SPEC-3.015','SPEC-3.016','SPEC-3.017','SPEC-3.018','SPEC-3.019']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0007', 'Platform', 'Architectural priorities: Security', 'SPEC-3 Architectural priorities', 1, 'backlog', true, '7fe37cda',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 17 requirement(s) from SPEC-3 Architectural priorities.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0007' and r.ref = any (array['SPEC-3.020','SPEC-3.021','SPEC-3.022','SPEC-3.023','SPEC-3.024','SPEC-3.025','SPEC-3.026','SPEC-3.027','SPEC-3.028','SPEC-3.029','SPEC-3.030','SPEC-3.031','SPEC-3.032','SPEC-3.033','SPEC-3.034','SPEC-3.035','SPEC-3.036']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0008', 'Platform', 'Application structure: rules', 'SPEC-4 Application structure', 1, 'backlog', false, '358bf827',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from SPEC-4 Application structure.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0008' and r.ref = any (array['SPEC-4.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0009', 'Platform', 'Application structure: B. Client Experience Portal', 'SPEC-4 Application structure', 1, 'backlog', true, 'b0be6a64',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 3 requirement(s) from SPEC-4 Application structure.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0009' and r.ref = any (array['SPEC-4.002','SPEC-4.003','SPEC-4.004']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0010', 'Shell and navigation', 'Internal navigation: Establish the following primary internal navigation structure', 'SPEC-5 Internal navigation', 2, 'backlog', false, 'bf36143a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 18 requirement(s) from SPEC-5 Internal navigation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0010' and r.ref = any (array['SPEC-5.001','SPEC-5.002','SPEC-5.003','SPEC-5.004','SPEC-5.005','SPEC-5.006','SPEC-5.007','SPEC-5.008','SPEC-5.009','SPEC-5.010','SPEC-5.011','SPEC-5.012','SPEC-5.013','SPEC-5.014','SPEC-5.015','SPEC-5.016','SPEC-5.017','SPEC-5.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0011', 'Shell and navigation', 'Internal navigation: rules', 'SPEC-5 Internal navigation', 2, 'backlog', false, '5d38ead8',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from SPEC-5 Internal navigation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0011' and r.ref = any (array['SPEC-5.019']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0012', 'Home and attention', 'Internal Command Center: rules', 'SPEC-6 Internal Command Center', 2, 'backlog', false, '19840e49',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 3 requirement(s) from SPEC-6 Internal Command Center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0012' and r.ref = any (array['SPEC-6.001','SPEC-6.023','SPEC-6.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0013', 'Home and attention', 'Internal Command Center: Include', 'SPEC-6 Internal Command Center', 2, 'backlog', false, '6e79d2a6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 21 requirement(s) from SPEC-6 Internal Command Center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0013' and r.ref = any (array['SPEC-6.002','SPEC-6.003','SPEC-6.004','SPEC-6.005','SPEC-6.006','SPEC-6.007','SPEC-6.008','SPEC-6.009','SPEC-6.010','SPEC-6.011','SPEC-6.012','SPEC-6.013','SPEC-6.014','SPEC-6.015','SPEC-6.016','SPEC-6.017','SPEC-6.018','SPEC-6.019','SPEC-6.020','SPEC-6.021','SPEC-6.022']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0014', 'Home and attention', 'Internal Command Center: Every actionable item should have', 'SPEC-6 Internal Command Center', 2, 'backlog', false, '4627ccb5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 7 requirement(s) from SPEC-6 Internal Command Center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0014' and r.ref = any (array['SPEC-6.025','SPEC-6.026','SPEC-6.027','SPEC-6.028','SPEC-6.029','SPEC-6.030','SPEC-6.031']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0015', 'Home and attention', 'Internal Command Center: The dashboard should answer', 'SPEC-6 Internal Command Center', 2, 'backlog', false, 'ae12b123',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 6 requirement(s) from SPEC-6 Internal Command Center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0015' and r.ref = any (array['SPEC-6.032','SPEC-6.033','SPEC-6.034','SPEC-6.035','SPEC-6.036','SPEC-6.037']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0016', 'Pipeline', 'Sales pipeline and CRM: rules', 'SPEC-7 Sales pipeline and CRM', 2, 'backlog', false, 'f3b9cbe2',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 4 requirement(s) from SPEC-7 Sales pipeline and CRM.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0016' and r.ref = any (array['SPEC-7.001','SPEC-7.036','SPEC-7.037','SPEC-7.038']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0017', 'Pipeline', 'Sales pipeline and CRM: Default stages', 'SPEC-7 Sales pipeline and CRM', 2, 'backlog', false, '2b6d0de8',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 15 requirement(s) from SPEC-7 Sales pipeline and CRM.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0017' and r.ref = any (array['SPEC-7.002','SPEC-7.003','SPEC-7.004','SPEC-7.005','SPEC-7.006','SPEC-7.007','SPEC-7.008','SPEC-7.009','SPEC-7.010','SPEC-7.011','SPEC-7.012','SPEC-7.013','SPEC-7.014','SPEC-7.015','SPEC-7.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0018', 'Pipeline', 'Sales pipeline and CRM: Every opportunity must include', 'SPEC-7 Sales pipeline and CRM', 2, 'backlog', false, '98766d07',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 19 requirement(s) from SPEC-7 Sales pipeline and CRM.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0018' and r.ref = any (array['SPEC-7.017','SPEC-7.018','SPEC-7.019','SPEC-7.020','SPEC-7.021','SPEC-7.022','SPEC-7.023','SPEC-7.024','SPEC-7.025','SPEC-7.026','SPEC-7.027','SPEC-7.028','SPEC-7.029','SPEC-7.030','SPEC-7.031','SPEC-7.032','SPEC-7.033','SPEC-7.034','SPEC-7.035']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0019', 'Clients', 'Organization and customer records: rules', 'SPEC-8 Organization and customer records', 2, 'backlog', false, '69df68dc',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 3 requirement(s) from SPEC-8 Organization and customer records.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0019' and r.ref = any (array['SPEC-8.001','SPEC-8.002','SPEC-8.026']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0020', 'Clients', 'Organization and customer records: Include', 'SPEC-8 Organization and customer records', 1, 'backlog', true, 'a59bebbb',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 23 requirement(s) from SPEC-8 Organization and customer records.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0020' and r.ref = any (array['SPEC-8.003','SPEC-8.004','SPEC-8.005','SPEC-8.006','SPEC-8.007','SPEC-8.008','SPEC-8.009','SPEC-8.010','SPEC-8.011','SPEC-8.012','SPEC-8.013','SPEC-8.014','SPEC-8.015','SPEC-8.016','SPEC-8.017','SPEC-8.018','SPEC-8.019','SPEC-8.020','SPEC-8.021','SPEC-8.022','SPEC-8.023','SPEC-8.024','SPEC-8.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0021', 'Discovery', 'Discovery Studio: rules', 'SPEC-9 Discovery Studio', 2, 'backlog', false, 'd0809ac9',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 1 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0021' and r.ref = any (array['SPEC-9.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0022', 'Discovery', 'Discovery Studio: Questionnaire builder / Support', 'SPEC-9 Discovery Studio', 2, 'backlog', false, '52763c1c',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 17 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0022' and r.ref = any (array['SPEC-9.002','SPEC-9.003','SPEC-9.004','SPEC-9.005','SPEC-9.006','SPEC-9.007','SPEC-9.008','SPEC-9.009','SPEC-9.010','SPEC-9.011','SPEC-9.012','SPEC-9.013','SPEC-9.014','SPEC-9.015','SPEC-9.016','SPEC-9.017','SPEC-9.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0023', 'Discovery', 'Discovery Studio: Questionnaire builder / Allow questionnaires to be', 'SPEC-9 Discovery Studio', 2, 'backlog', false, '88650e58',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 9 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0023' and r.ref = any (array['SPEC-9.019','SPEC-9.020','SPEC-9.021','SPEC-9.022','SPEC-9.023','SPEC-9.024','SPEC-9.025','SPEC-9.026','SPEC-9.027']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0024', 'Discovery', 'Discovery Studio: Questionnaire builder', 'SPEC-9 Discovery Studio', 2, 'backlog', false, 'b646428f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 2 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0024' and r.ref = any (array['SPEC-9.028','SPEC-9.029']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0025', 'Discovery', 'Discovery Studio: Questionnaire template library / Create initial templates for', 'SPEC-9 Discovery Studio', 3, 'backlog', false, 'fbda759a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 11 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0025' and r.ref = any (array['SPEC-9.030','SPEC-9.031','SPEC-9.032','SPEC-9.033','SPEC-9.034','SPEC-9.035','SPEC-9.036','SPEC-9.037','SPEC-9.038','SPEC-9.039','SPEC-9.040']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0026', 'Discovery', 'Discovery Studio: Discovery categories / Questionnaires should identify', 'SPEC-9 Discovery Studio', 1, 'backlog', true, 'd616f644',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 22 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0026' and r.ref = any (array['SPEC-9.041','SPEC-9.042','SPEC-9.043','SPEC-9.044','SPEC-9.045','SPEC-9.046','SPEC-9.047','SPEC-9.048','SPEC-9.049','SPEC-9.050','SPEC-9.051','SPEC-9.052','SPEC-9.053','SPEC-9.054','SPEC-9.055','SPEC-9.056','SPEC-9.057','SPEC-9.058','SPEC-9.059','SPEC-9.060','SPEC-9.061','SPEC-9.062']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0027', 'Discovery', 'Discovery Studio: Discovery intelligence', 'SPEC-9 Discovery Studio', 3, 'backlog', true, '3bb5ccbd',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 2 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0027' and r.ref = any (array['SPEC-9.063','SPEC-9.076']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0028', 'Discovery', 'Discovery Studio: Discovery intelligence / The brief should identify', 'SPEC-9 Discovery Studio', 3, 'backlog', false, '00f8544a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 12 requirement(s) from SPEC-9 Discovery Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0028' and r.ref = any (array['SPEC-9.064','SPEC-9.065','SPEC-9.066','SPEC-9.067','SPEC-9.068','SPEC-9.069','SPEC-9.070','SPEC-9.071','SPEC-9.072','SPEC-9.073','SPEC-9.074','SPEC-9.075']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0029', 'Meetings', 'Meeting and consultation management: rules', 'SPEC-10 Meeting and consultation management', 2, 'backlog', false, 'e15c534d',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 3 requirement(s) from SPEC-10 Meeting and consultation management.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0029' and r.ref = any (array['SPEC-10.001','SPEC-10.016','SPEC-10.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0030', 'Meetings', 'Meeting and consultation management: Include', 'SPEC-10 Meeting and consultation management', 2, 'backlog', false, 'ee9a6ebc',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 14 requirement(s) from SPEC-10 Meeting and consultation management.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0030' and r.ref = any (array['SPEC-10.002','SPEC-10.003','SPEC-10.004','SPEC-10.005','SPEC-10.006','SPEC-10.007','SPEC-10.008','SPEC-10.009','SPEC-10.010','SPEC-10.011','SPEC-10.012','SPEC-10.013','SPEC-10.014','SPEC-10.015']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0031', 'Data sources', 'Data source and integration registry: rules', 'SPEC-11 Data source and integration registry', 1, 'backlog', true, 'e9fcb7ad',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 3 requirement(s) from SPEC-11 Data source and integration registry.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0031' and r.ref = any (array['SPEC-11.001','SPEC-11.040','SPEC-11.041']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0032', 'Data sources', 'Data source and integration registry: Every data source should include', 'SPEC-11 Data source and integration registry', 1, 'backlog', true, '58e2dc1d',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 23 requirement(s) from SPEC-11 Data source and integration registry.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0032' and r.ref = any (array['SPEC-11.002','SPEC-11.003','SPEC-11.004','SPEC-11.005','SPEC-11.006','SPEC-11.007','SPEC-11.008','SPEC-11.009','SPEC-11.010','SPEC-11.011','SPEC-11.012','SPEC-11.013','SPEC-11.014','SPEC-11.015','SPEC-11.016','SPEC-11.017','SPEC-11.018','SPEC-11.019','SPEC-11.020','SPEC-11.021','SPEC-11.022','SPEC-11.023','SPEC-11.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0033', 'Data sources', 'Data source and integration registry: Support data sources such as', 'SPEC-11 Data source and integration registry', 2, 'backlog', false, '12e9cd43',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 15 requirement(s) from SPEC-11 Data source and integration registry.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0033' and r.ref = any (array['SPEC-11.025','SPEC-11.026','SPEC-11.027','SPEC-11.028','SPEC-11.029','SPEC-11.030','SPEC-11.031','SPEC-11.032','SPEC-11.033','SPEC-11.034','SPEC-11.035','SPEC-11.036','SPEC-11.037','SPEC-11.038','SPEC-11.039']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0034', 'Requirements', 'Requirements management engine: rules', 'SPEC-12 Requirements management engine', 1, 'backlog', false, 'e4a3be6f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 4 requirement(s) from SPEC-12 Requirements management engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0034' and r.ref = any (array['SPEC-12.001','SPEC-12.045','SPEC-12.046','SPEC-12.047']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0035', 'Requirements', 'Requirements management engine: Each requirement must have', 'SPEC-12 Requirements management engine', 1, 'backlog', false, '55b31994',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 20 requirement(s) from SPEC-12 Requirements management engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0035' and r.ref = any (array['SPEC-12.002','SPEC-12.003','SPEC-12.004','SPEC-12.005','SPEC-12.006','SPEC-12.007','SPEC-12.008','SPEC-12.009','SPEC-12.010','SPEC-12.011','SPEC-12.012','SPEC-12.013','SPEC-12.014','SPEC-12.015','SPEC-12.016','SPEC-12.017','SPEC-12.018','SPEC-12.019','SPEC-12.020','SPEC-12.021']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0036', 'Requirements', 'Requirements management engine: Support requirement categories including', 'SPEC-12 Requirements management engine', 1, 'backlog', true, '96d23bb8',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 12 requirement(s) from SPEC-12 Requirements management engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0036' and r.ref = any (array['SPEC-12.022','SPEC-12.023','SPEC-12.024','SPEC-12.025','SPEC-12.026','SPEC-12.027','SPEC-12.028','SPEC-12.029','SPEC-12.030','SPEC-12.031','SPEC-12.032','SPEC-12.033']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0037', 'Requirements', 'Requirements management engine: Support requirements being', 'SPEC-12 Requirements management engine', 1, 'backlog', false, '9ee6a856',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 11 requirement(s) from SPEC-12 Requirements management engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0037' and r.ref = any (array['SPEC-12.034','SPEC-12.035','SPEC-12.036','SPEC-12.037','SPEC-12.038','SPEC-12.039','SPEC-12.040','SPEC-12.041','SPEC-12.042','SPEC-12.043','SPEC-12.044']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0038', 'Commercial', 'Proposal Studio and pricing engine: rules', 'SPEC-13 Proposal Studio and pricing engine', 2, 'backlog', false, 'f80b246b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 6 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0038' and r.ref = any (array['SPEC-13.001','SPEC-13.017','SPEC-13.033','SPEC-13.034','SPEC-13.041','SPEC-13.054']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0039', 'Commercial', 'Proposal Studio and pricing engine: Support', 'SPEC-13 Proposal Studio and pricing engine', 2, 'backlog', false, '7bbf03ad',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 15 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0039' and r.ref = any (array['SPEC-13.002','SPEC-13.003','SPEC-13.004','SPEC-13.005','SPEC-13.006','SPEC-13.007','SPEC-13.008','SPEC-13.009','SPEC-13.010','SPEC-13.011','SPEC-13.012','SPEC-13.013','SPEC-13.014','SPEC-13.015','SPEC-13.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0040', 'Commercial', 'Proposal Studio and pricing engine: Each pricing component should contain', 'SPEC-13 Proposal Studio and pricing engine', 1, 'backlog', true, '66803a9a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 10 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0040' and r.ref = any (array['SPEC-13.018','SPEC-13.019','SPEC-13.020','SPEC-13.021','SPEC-13.022','SPEC-13.023','SPEC-13.024','SPEC-13.025','SPEC-13.026','SPEC-13.027']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0041', 'Commercial', 'Proposal Studio and pricing engine: Initial example pricing', 'SPEC-13 Proposal Studio and pricing engine', 2, 'backlog', false, '0644b8c3',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 5 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0041' and r.ref = any (array['SPEC-13.028','SPEC-13.029','SPEC-13.030','SPEC-13.031','SPEC-13.032']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0042', 'Commercial', 'Proposal Studio and pricing engine: Include an internal customer value calculator that estimates', 'SPEC-13 Proposal Studio and pricing engine', 3, 'backlog', false, '3dc0b2c8',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 6 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0042' and r.ref = any (array['SPEC-13.035','SPEC-13.036','SPEC-13.037','SPEC-13.038','SPEC-13.039','SPEC-13.040']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0043', 'Commercial', 'Proposal Studio and pricing engine: Generate professional customer-facing proposals with', 'SPEC-13 Proposal Studio and pricing engine', 2, 'backlog', false, '99ed59ad',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 12 requirement(s) from SPEC-13 Proposal Studio and pricing engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0043' and r.ref = any (array['SPEC-13.042','SPEC-13.043','SPEC-13.044','SPEC-13.045','SPEC-13.046','SPEC-13.047','SPEC-13.048','SPEC-13.049','SPEC-13.050','SPEC-13.051','SPEC-13.052','SPEC-13.053']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0044', 'Marketplace', 'Customer enhancement marketplace: rules', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, 'b39a4386',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 3 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0044' and r.ref = any (array['SPEC-14.001','SPEC-14.002','SPEC-14.003']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0045', 'Marketplace', 'Customer enhancement marketplace: Each enhancement should display', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, 'a1263468',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 12 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0045' and r.ref = any (array['SPEC-14.004','SPEC-14.005','SPEC-14.006','SPEC-14.007','SPEC-14.008','SPEC-14.009','SPEC-14.010','SPEC-14.011','SPEC-14.012','SPEC-14.013','SPEC-14.014','SPEC-14.015']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0046', 'Marketplace', 'Customer enhancement marketplace: Example enhancements', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, '9aa7c7e5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 12 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0046' and r.ref = any (array['SPEC-14.016','SPEC-14.017','SPEC-14.018','SPEC-14.019','SPEC-14.020','SPEC-14.021','SPEC-14.022','SPEC-14.023','SPEC-14.024','SPEC-14.025','SPEC-14.026','SPEC-14.027']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0047', 'Marketplace', 'Customer enhancement marketplace: Allow internal personnel to', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, '94ddc039',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 9 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0047' and r.ref = any (array['SPEC-14.028','SPEC-14.029','SPEC-14.030','SPEC-14.031','SPEC-14.032','SPEC-14.033','SPEC-14.034','SPEC-14.035','SPEC-14.036']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0048', 'Marketplace', 'Customer enhancement marketplace: The customer should be able to select multiple enhancements and see', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, '32111238',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 5 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0048' and r.ref = any (array['SPEC-14.037','SPEC-14.038','SPEC-14.039','SPEC-14.040','SPEC-14.041']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0049', 'Marketplace', 'Customer enhancement marketplace: Enhancement request workflow / When a customer submits an enhancement request', 'SPEC-14 Customer enhancement marketplace', 1, 'backlog', true, 'ed146d10',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 17 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0049' and r.ref = any (array['SPEC-14.042','SPEC-14.043','SPEC-14.044','SPEC-14.045','SPEC-14.046','SPEC-14.047','SPEC-14.048','SPEC-14.049','SPEC-14.050','SPEC-14.051','SPEC-14.052','SPEC-14.053','SPEC-14.054','SPEC-14.055','SPEC-14.056','SPEC-14.057','SPEC-14.058']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0050', 'Marketplace', 'Customer enhancement marketplace: Enhancement request workflow', 'SPEC-14 Customer enhancement marketplace', 1, 'backlog', true, '2b349d07',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 1 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0050' and r.ref = any (array['SPEC-14.059']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0051', 'Marketplace', 'Customer enhancement marketplace: Phase-dependent payment rules', 'SPEC-14 Customer enhancement marketplace', 1, 'backlog', true, 'fb5f2de4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 2 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0051' and r.ref = any (array['SPEC-14.060','SPEC-14.069']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0052', 'Marketplace', 'Customer enhancement marketplace: Phase-dependent payment rules / Example defaults', 'SPEC-14 Customer enhancement marketplace', 2, 'backlog', false, 'e3d9d23e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 8 requirement(s) from SPEC-14 Customer enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0052' and r.ref = any (array['SPEC-14.061','SPEC-14.062','SPEC-14.063','SPEC-14.064','SPEC-14.065','SPEC-14.066','SPEC-14.067','SPEC-14.068']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0053', 'Lifecycle and gates', 'Project lifecycle engine: rules', 'SPEC-15 Project lifecycle engine', 1, 'backlog', true, 'eb347228',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 5 requirement(s) from SPEC-15 Project lifecycle engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0053' and r.ref = any (array['SPEC-15.001','SPEC-15.026','SPEC-15.027','SPEC-15.028','SPEC-15.029']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0054', 'Lifecycle and gates', 'Project lifecycle engine: Default internal phases', 'SPEC-15 Project lifecycle engine', 2, 'backlog', false, '64426254',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 11 requirement(s) from SPEC-15 Project lifecycle engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0054' and r.ref = any (array['SPEC-15.002','SPEC-15.003','SPEC-15.004','SPEC-15.005','SPEC-15.006','SPEC-15.007','SPEC-15.008','SPEC-15.009','SPEC-15.010','SPEC-15.011','SPEC-15.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0055', 'Lifecycle and gates', 'Project lifecycle engine: Each phase must support', 'SPEC-15 Project lifecycle engine', 1, 'backlog', true, '862615f4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 13 requirement(s) from SPEC-15 Project lifecycle engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0055' and r.ref = any (array['SPEC-15.013','SPEC-15.014','SPEC-15.015','SPEC-15.016','SPEC-15.017','SPEC-15.018','SPEC-15.019','SPEC-15.020','SPEC-15.021','SPEC-15.022','SPEC-15.023','SPEC-15.024','SPEC-15.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0056', 'Customer tracker', 'Customer-facing project tracker: rules', 'SPEC-16 Customer-facing project tracker', 2, 'backlog', false, '03a5e6b9',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 6 requirement(s) from SPEC-16 Customer-facing project tracker.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0056' and r.ref = any (array['SPEC-16.001','SPEC-16.002','SPEC-16.025','SPEC-16.026','SPEC-16.027','SPEC-16.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0057', 'Customer tracker', 'Customer-facing project tracker: The customer should immediately understand', 'SPEC-16 Customer-facing project tracker', 2, 'backlog', false, 'c0659799',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 7 requirement(s) from SPEC-16 Customer-facing project tracker.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0057' and r.ref = any (array['SPEC-16.003','SPEC-16.004','SPEC-16.005','SPEC-16.006','SPEC-16.007','SPEC-16.008','SPEC-16.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0058', 'Customer tracker', 'Customer-facing project tracker: Simplified customer-facing phases', 'SPEC-16 Customer-facing project tracker', 2, 'backlog', false, '85c42d85',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 7 requirement(s) from SPEC-16 Customer-facing project tracker.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0058' and r.ref = any (array['SPEC-16.010','SPEC-16.011','SPEC-16.012','SPEC-16.013','SPEC-16.014','SPEC-16.015','SPEC-16.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0059', 'Customer tracker', 'Customer-facing project tracker: Allow customers to select individual phases to view', 'SPEC-16 Customer-facing project tracker', 2, 'backlog', false, 'fe16494f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-16 Customer-facing project tracker.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0059' and r.ref = any (array['SPEC-16.017','SPEC-16.018','SPEC-16.019','SPEC-16.020','SPEC-16.021','SPEC-16.022','SPEC-16.023','SPEC-16.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0060', 'Creative approvals', 'Creative Studio and approval center: rules', 'SPEC-17 Creative Studio and approval center', 2, 'backlog', false, '6a170014',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from SPEC-17 Creative Studio and approval center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0060' and r.ref = any (array['SPEC-17.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0061', 'Creative approvals', 'Creative Studio and approval center: Support', 'SPEC-17 Creative Studio and approval center', 2, 'backlog', false, '362292a7',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 12 requirement(s) from SPEC-17 Creative Studio and approval center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0061' and r.ref = any (array['SPEC-17.002','SPEC-17.003','SPEC-17.004','SPEC-17.005','SPEC-17.006','SPEC-17.007','SPEC-17.008','SPEC-17.009','SPEC-17.010','SPEC-17.011','SPEC-17.012','SPEC-17.013']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0062', 'Creative approvals', 'Creative Studio and approval center: Internal users must be able to', 'SPEC-17 Creative Studio and approval center', 2, 'backlog', false, '8407ec84',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-17 Creative Studio and approval center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0062' and r.ref = any (array['SPEC-17.014','SPEC-17.015','SPEC-17.016','SPEC-17.017','SPEC-17.018','SPEC-17.019','SPEC-17.020','SPEC-17.021']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0063', 'Creative approvals', 'Creative Studio and approval center: Customers must be able to', 'SPEC-17 Creative Studio and approval center', 2, 'backlog', false, 'f77cc666',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 7 requirement(s) from SPEC-17 Creative Studio and approval center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0063' and r.ref = any (array['SPEC-17.022','SPEC-17.023','SPEC-17.024','SPEC-17.025','SPEC-17.026','SPEC-17.027','SPEC-17.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0064', 'Creative approvals', 'Creative Studio and approval center: Every approval must identify', 'SPEC-17 Creative Studio and approval center', 1, 'backlog', true, '3d31164e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 6 requirement(s) from SPEC-17 Creative Studio and approval center.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0064' and r.ref = any (array['SPEC-17.029','SPEC-17.030','SPEC-17.031','SPEC-17.032','SPEC-17.033','SPEC-17.034']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0065', 'Build Studio', 'Build Studio: rules', 'SPEC-18 Build Studio', 2, 'backlog', false, '02abcd5e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0065' and r.ref = any (array['SPEC-18.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0066', 'Build Studio', 'Build Studio: Development checklists should be generated from', 'SPEC-18 Build Studio', 1, 'backlog', true, '723d6b1b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0066' and r.ref = any (array['SPEC-18.002','SPEC-18.003','SPEC-18.004','SPEC-18.005','SPEC-18.006','SPEC-18.007','SPEC-18.008','SPEC-18.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0067', 'Build Studio', 'Build Studio: Foundation', 'SPEC-18 Build Studio', 1, 'backlog', true, 'af93e172',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0067' and r.ref = any (array['SPEC-18.010','SPEC-18.011','SPEC-18.012','SPEC-18.013','SPEC-18.014','SPEC-18.015','SPEC-18.016','SPEC-18.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0068', 'Build Studio', 'Build Studio: Application development', 'SPEC-18 Build Studio', 2, 'backlog', false, '68ee5838',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 7 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0068' and r.ref = any (array['SPEC-18.018','SPEC-18.019','SPEC-18.020','SPEC-18.021','SPEC-18.022','SPEC-18.023','SPEC-18.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0069', 'Build Studio', 'Build Studio: Data and integrations', 'SPEC-18 Build Studio', 2, 'backlog', false, 'db3d4b44',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 6 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0069' and r.ref = any (array['SPEC-18.025','SPEC-18.026','SPEC-18.027','SPEC-18.028','SPEC-18.029','SPEC-18.030']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0070', 'Build Studio', 'Build Studio: Quality and security', 'SPEC-18 Build Studio', 1, 'backlog', true, 'e70c98f6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 9 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0070' and r.ref = any (array['SPEC-18.031','SPEC-18.032','SPEC-18.033','SPEC-18.034','SPEC-18.035','SPEC-18.036','SPEC-18.037','SPEC-18.038','SPEC-18.039']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0071', 'Build Studio', 'Build Studio: Delivery preparation', 'SPEC-18 Build Studio', 2, 'backlog', false, '83394b55',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 6 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0071' and r.ref = any (array['SPEC-18.040','SPEC-18.041','SPEC-18.042','SPEC-18.043','SPEC-18.044','SPEC-18.061']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0072', 'Build Studio', 'Build Studio: Delivery preparation / Each task should support', 'SPEC-18 Build Studio', 2, 'backlog', false, '3f6a18d6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 16 requirement(s) from SPEC-18 Build Studio.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0072' and r.ref = any (array['SPEC-18.045','SPEC-18.046','SPEC-18.047','SPEC-18.048','SPEC-18.049','SPEC-18.050','SPEC-18.051','SPEC-18.052','SPEC-18.053','SPEC-18.054','SPEC-18.055','SPEC-18.056','SPEC-18.057','SPEC-18.058','SPEC-18.059','SPEC-18.060']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0073', 'Prompt engine', 'AI prompt generation engine: rules', 'SPEC-19 AI prompt generation engine', 1, 'backlog', true, '4326062c',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 4 requirement(s) from SPEC-19 AI prompt generation engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0073' and r.ref = any (array['SPEC-19.001','SPEC-19.029','SPEC-19.040','SPEC-19.041']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0074', 'Prompt engine', 'AI prompt generation engine: Support target environments including', 'SPEC-19 AI prompt generation engine', 2, 'backlog', false, 'd27ffe43',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 4 requirement(s) from SPEC-19 AI prompt generation engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0074' and r.ref = any (array['SPEC-19.002','SPEC-19.003','SPEC-19.004','SPEC-19.005']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0075', 'Prompt engine', 'AI prompt generation engine: Support prompt types including', 'SPEC-19 AI prompt generation engine', 1, 'backlog', true, 'fa9af4fa',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 11 requirement(s) from SPEC-19 AI prompt generation engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0075' and r.ref = any (array['SPEC-19.006','SPEC-19.007','SPEC-19.008','SPEC-19.009','SPEC-19.010','SPEC-19.011','SPEC-19.012','SPEC-19.013','SPEC-19.014','SPEC-19.015','SPEC-19.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0076', 'Prompt engine', 'AI prompt generation engine: Allow users to select context from', 'SPEC-19 AI prompt generation engine', 1, 'backlog', true, '15910092',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 12 requirement(s) from SPEC-19 AI prompt generation engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0076' and r.ref = any (array['SPEC-19.017','SPEC-19.018','SPEC-19.019','SPEC-19.020','SPEC-19.021','SPEC-19.022','SPEC-19.023','SPEC-19.024','SPEC-19.025','SPEC-19.026','SPEC-19.027','SPEC-19.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0077', 'Prompt engine', 'AI prompt generation engine: Support', 'SPEC-19 AI prompt generation engine', 2, 'backlog', false, '9f008039',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 10 requirement(s) from SPEC-19 AI prompt generation engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0077' and r.ref = any (array['SPEC-19.030','SPEC-19.031','SPEC-19.032','SPEC-19.033','SPEC-19.034','SPEC-19.035','SPEC-19.036','SPEC-19.037','SPEC-19.038','SPEC-19.039']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0078', 'Quality assurance', 'Quality assurance engine: rules', 'SPEC-20 Quality assurance engine', 1, 'backlog', true, '1d9db33c',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 3 requirement(s) from SPEC-20 Quality assurance engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0078' and r.ref = any (array['SPEC-20.001','SPEC-20.023','SPEC-20.029']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0079', 'Quality assurance', 'Quality assurance engine: Each test case should include', 'SPEC-20 Quality assurance engine', 2, 'backlog', false, '7c46902d',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 13 requirement(s) from SPEC-20 Quality assurance engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0079' and r.ref = any (array['SPEC-20.002','SPEC-20.003','SPEC-20.004','SPEC-20.005','SPEC-20.006','SPEC-20.007','SPEC-20.008','SPEC-20.009','SPEC-20.010','SPEC-20.011','SPEC-20.012','SPEC-20.013','SPEC-20.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0080', 'Quality assurance', 'Quality assurance engine: Support', 'SPEC-20 Quality assurance engine', 1, 'backlog', true, 'a9fe56ec',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-20 Quality assurance engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0080' and r.ref = any (array['SPEC-20.015','SPEC-20.016','SPEC-20.017','SPEC-20.018','SPEC-20.019','SPEC-20.020','SPEC-20.021','SPEC-20.022']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0081', 'Quality assurance', 'Quality assurance engine: Clearly distinguish', 'SPEC-20 Quality assurance engine', 2, 'backlog', false, '3dfc7d49',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 5 requirement(s) from SPEC-20 Quality assurance engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0081' and r.ref = any (array['SPEC-20.024','SPEC-20.025','SPEC-20.026','SPEC-20.027','SPEC-20.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0082', 'Sandbox and acceptance', 'Sandbox and customer acceptance: rules', 'SPEC-21 Sandbox and customer acceptance', 2, 'backlog', false, '91e17d25',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 2 requirement(s) from SPEC-21 Sandbox and customer acceptance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0082' and r.ref = any (array['SPEC-21.001','SPEC-21.013']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0083', 'Sandbox and acceptance', 'Sandbox and customer acceptance: Support', 'SPEC-21 Sandbox and customer acceptance', 1, 'backlog', true, 'cb5f965b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 11 requirement(s) from SPEC-21 Sandbox and customer acceptance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0083' and r.ref = any (array['SPEC-21.002','SPEC-21.003','SPEC-21.004','SPEC-21.005','SPEC-21.006','SPEC-21.007','SPEC-21.008','SPEC-21.009','SPEC-21.010','SPEC-21.011','SPEC-21.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0084', 'Sandbox and acceptance', 'Sandbox and customer acceptance: Customer acceptance must be associated with', 'SPEC-21 Sandbox and customer acceptance', 1, 'backlog', true, '7d4557a2',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 6 requirement(s) from SPEC-21 Sandbox and customer acceptance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0084' and r.ref = any (array['SPEC-21.014','SPEC-21.015','SPEC-21.016','SPEC-21.017','SPEC-21.018','SPEC-21.019']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0085', 'Agreements', 'Agreements and commercial documentation: rules', 'SPEC-22 Agreements and commercial documentation', 2, 'backlog', false, 'cf8c7cb4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 5 requirement(s) from SPEC-22 Agreements and commercial documentation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0085' and r.ref = any (array['SPEC-22.001','SPEC-22.014','SPEC-22.015','SPEC-22.016','SPEC-22.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0086', 'Agreements', 'Agreements and commercial documentation: Support', 'SPEC-22 Agreements and commercial documentation', 2, 'backlog', false, 'c54dca11',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 12 requirement(s) from SPEC-22 Agreements and commercial documentation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0086' and r.ref = any (array['SPEC-22.002','SPEC-22.003','SPEC-22.004','SPEC-22.005','SPEC-22.006','SPEC-22.007','SPEC-22.008','SPEC-22.009','SPEC-22.010','SPEC-22.011','SPEC-22.012','SPEC-22.013']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0087', 'Finance', 'Financial management: rules', 'SPEC-23 Financial management', 1, 'backlog', true, '16e4899a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 6 requirement(s) from SPEC-23 Financial management.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0087' and r.ref = any (array['SPEC-23.001','SPEC-23.019','SPEC-23.023','SPEC-23.024','SPEC-23.025','SPEC-23.026']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0088', 'Finance', 'Financial management: Include', 'SPEC-23 Financial management', 2, 'backlog', false, '7d7d5ea1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 17 requirement(s) from SPEC-23 Financial management.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0088' and r.ref = any (array['SPEC-23.002','SPEC-23.003','SPEC-23.004','SPEC-23.005','SPEC-23.006','SPEC-23.007','SPEC-23.008','SPEC-23.009','SPEC-23.010','SPEC-23.011','SPEC-23.012','SPEC-23.013','SPEC-23.014','SPEC-23.015','SPEC-23.016','SPEC-23.017','SPEC-23.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0089', 'Finance', 'Financial management: Example default', 'SPEC-23 Financial management', 2, 'backlog', false, 'e41e0184',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 3 requirement(s) from SPEC-23 Financial management.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0089' and r.ref = any (array['SPEC-23.020','SPEC-23.021','SPEC-23.022']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0090', 'Delivery', 'Delivery and handover: rules', 'SPEC-24 Delivery and handover', 2, 'backlog', false, 'd3b4d229',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 2 requirement(s) from SPEC-24 Delivery and handover.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0090' and r.ref = any (array['SPEC-24.001','SPEC-24.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0091', 'Delivery', 'Delivery and handover: Include', 'SPEC-24 Delivery and handover', 1, 'backlog', true, '4e046d39',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 16 requirement(s) from SPEC-24 Delivery and handover.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0091' and r.ref = any (array['SPEC-24.002','SPEC-24.003','SPEC-24.004','SPEC-24.005','SPEC-24.006','SPEC-24.007','SPEC-24.008','SPEC-24.009','SPEC-24.010','SPEC-24.011','SPEC-24.012','SPEC-24.013','SPEC-24.014','SPEC-24.015','SPEC-24.016','SPEC-24.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0092', 'Delivery', 'Delivery and handover: Required checks should include', 'SPEC-24 Delivery and handover', 1, 'backlog', true, 'b135345e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 8 requirement(s) from SPEC-24 Delivery and handover.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0092' and r.ref = any (array['SPEC-24.019','SPEC-24.020','SPEC-24.021','SPEC-24.022','SPEC-24.023','SPEC-24.024','SPEC-24.025','SPEC-24.026']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0093', 'Warranty and maintenance', 'Warranty and maintenance: rules', 'SPEC-25 Warranty and maintenance', 2, 'backlog', false, 'f7d39550',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 5 requirement(s) from SPEC-25 Warranty and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0093' and r.ref = any (array['SPEC-25.001','SPEC-25.019','SPEC-25.026','SPEC-25.027','SPEC-25.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0094', 'Warranty and maintenance', 'Warranty and maintenance: Include', 'SPEC-25 Warranty and maintenance', 2, 'backlog', false, 'f6681223',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 13 requirement(s) from SPEC-25 Warranty and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0094' and r.ref = any (array['SPEC-25.002','SPEC-25.003','SPEC-25.004','SPEC-25.005','SPEC-25.006','SPEC-25.007','SPEC-25.008','SPEC-25.009','SPEC-25.010','SPEC-25.011','SPEC-25.012','SPEC-25.013','SPEC-25.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0095', 'Warranty and maintenance', 'Warranty and maintenance: Standard Care', 'SPEC-25 Warranty and maintenance', 2, 'backlog', false, '86b54795',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 2 requirement(s) from SPEC-25 Warranty and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0095' and r.ref = any (array['SPEC-25.015','SPEC-25.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0096', 'Warranty and maintenance', 'Warranty and maintenance: Priority Care', 'SPEC-25 Warranty and maintenance', 2, 'backlog', false, '542d1c73',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 2 requirement(s) from SPEC-25 Warranty and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0096' and r.ref = any (array['SPEC-25.017','SPEC-25.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0097', 'Warranty and maintenance', 'Warranty and maintenance: Support ticket classifications', 'SPEC-25 Warranty and maintenance', 2, 'backlog', false, 'ede4c7f9',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 6 requirement(s) from SPEC-25 Warranty and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0097' and r.ref = any (array['SPEC-25.020','SPEC-25.021','SPEC-25.022','SPEC-25.023','SPEC-25.024','SPEC-25.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0098', 'Blueprints', 'Industry blueprint library: rules', 'SPEC-26 Industry blueprint library', 3, 'backlog', false, '5fed23a6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from SPEC-26 Industry blueprint library.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0098' and r.ref = any (array['SPEC-26.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0099', 'Blueprints', 'Industry blueprint library: Universal Core', 'SPEC-26 Industry blueprint library', 1, 'backlog', true, 'db4f80c3',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 10 requirement(s) from SPEC-26 Industry blueprint library.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0099' and r.ref = any (array['SPEC-26.002','SPEC-26.003','SPEC-26.004','SPEC-26.005','SPEC-26.006','SPEC-26.007','SPEC-26.008','SPEC-26.009','SPEC-26.010','SPEC-26.011']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0100', 'Blueprints', 'Industry blueprint library: Industry Blueprint', 'SPEC-26 Industry blueprint library', 3, 'backlog', false, '32c59519',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 10 requirement(s) from SPEC-26 Industry blueprint library.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0100' and r.ref = any (array['SPEC-26.012','SPEC-26.013','SPEC-26.014','SPEC-26.015','SPEC-26.016','SPEC-26.017','SPEC-26.018','SPEC-26.019','SPEC-26.020','SPEC-26.021']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0101', 'Blueprints', 'Industry blueprint library: Customer Configuration', 'SPEC-26 Industry blueprint library', 3, 'backlog', false, '0d0ca76e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 9 requirement(s) from SPEC-26 Industry blueprint library.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0101' and r.ref = any (array['SPEC-26.022','SPEC-26.023','SPEC-26.024','SPEC-26.025','SPEC-26.026','SPEC-26.027','SPEC-26.038','SPEC-26.039','SPEC-26.040']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0102', 'Blueprints', 'Industry blueprint library: Customer Configuration / Create a blueprint management system supporting', 'SPEC-26 Industry blueprint library', 3, 'backlog', false, 'f4bb9b2a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 10 requirement(s) from SPEC-26 Industry blueprint library.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0102' and r.ref = any (array['SPEC-26.028','SPEC-26.029','SPEC-26.030','SPEC-26.031','SPEC-26.032','SPEC-26.033','SPEC-26.034','SPEC-26.035','SPEC-26.036','SPEC-26.037']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0103', 'Automation', 'Automation and workflow engine: rules', 'SPEC-27 Automation and workflow engine', 3, 'backlog', false, 'd9901add',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 4 requirement(s) from SPEC-27 Automation and workflow engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0103' and r.ref = any (array['SPEC-27.001','SPEC-27.047','SPEC-27.048','SPEC-27.049']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0104', 'Automation', 'Automation and workflow engine: Support', 'SPEC-27 Automation and workflow engine', 1, 'backlog', true, '8bbbb684',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 11 requirement(s) from SPEC-27 Automation and workflow engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0104' and r.ref = any (array['SPEC-27.002','SPEC-27.003','SPEC-27.004','SPEC-27.005','SPEC-27.006','SPEC-27.007','SPEC-27.008','SPEC-27.009','SPEC-27.010','SPEC-27.011','SPEC-27.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0105', 'Automation', 'Automation and workflow engine: Example triggers', 'SPEC-27 Automation and workflow engine', 3, 'backlog', false, '19e19a75',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 22 requirement(s) from SPEC-27 Automation and workflow engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0105' and r.ref = any (array['SPEC-27.013','SPEC-27.014','SPEC-27.015','SPEC-27.016','SPEC-27.017','SPEC-27.018','SPEC-27.019','SPEC-27.020','SPEC-27.021','SPEC-27.022','SPEC-27.023','SPEC-27.024','SPEC-27.025','SPEC-27.026','SPEC-27.027','SPEC-27.028','SPEC-27.029','SPEC-27.030','SPEC-27.031','SPEC-27.032','SPEC-27.033','SPEC-27.034']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0106', 'Automation', 'Automation and workflow engine: Example actions', 'SPEC-27 Automation and workflow engine', 3, 'backlog', false, '2e55264c',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 12 requirement(s) from SPEC-27 Automation and workflow engine.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0106' and r.ref = any (array['SPEC-27.035','SPEC-27.036','SPEC-27.037','SPEC-27.038','SPEC-27.039','SPEC-27.040','SPEC-27.041','SPEC-27.042','SPEC-27.043','SPEC-27.044','SPEC-27.045','SPEC-27.046']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0107', 'Customer portal', 'Customer portal navigation: rules', 'SPEC-28 Customer portal navigation', 2, 'backlog', false, 'c5c496e6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 5 requirement(s) from SPEC-28 Customer portal navigation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0107' and r.ref = any (array['SPEC-28.001','SPEC-28.015','SPEC-28.016','SPEC-28.017','SPEC-28.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0108', 'Customer portal', 'Customer portal navigation: Suggested sections', 'SPEC-28 Customer portal navigation', 2, 'backlog', false, 'e781803a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 13 requirement(s) from SPEC-28 Customer portal navigation.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0108' and r.ref = any (array['SPEC-28.002','SPEC-28.003','SPEC-28.004','SPEC-28.005','SPEC-28.006','SPEC-28.007','SPEC-28.008','SPEC-28.009','SPEC-28.010','SPEC-28.011','SPEC-28.012','SPEC-28.013','SPEC-28.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0109', 'Design system', 'User experience and design standards: rules', 'SPEC-29 User experience and design standards', 1, 'backlog', false, 'db658d65',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 7 requirement(s) from SPEC-29 User experience and design standards.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0109' and r.ref = any (array['SPEC-29.001','SPEC-29.002','SPEC-29.026','SPEC-29.027','SPEC-29.028','SPEC-29.029','SPEC-29.030']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0110', 'Design system', 'User experience and design standards: Avoid', 'SPEC-29 User experience and design standards', 1, 'backlog', false, 'f5ccdc3f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 10 requirement(s) from SPEC-29 User experience and design standards.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0110' and r.ref = any (array['SPEC-29.003','SPEC-29.004','SPEC-29.005','SPEC-29.006','SPEC-29.007','SPEC-29.008','SPEC-29.009','SPEC-29.010','SPEC-29.011','SPEC-29.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0111', 'Design system', 'User experience and design standards: Prioritize', 'SPEC-29 User experience and design standards', 1, 'backlog', false, '97e47116',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 13 requirement(s) from SPEC-29 User experience and design standards.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0111' and r.ref = any (array['SPEC-29.013','SPEC-29.014','SPEC-29.015','SPEC-29.016','SPEC-29.017','SPEC-29.018','SPEC-29.019','SPEC-29.020','SPEC-29.021','SPEC-29.022','SPEC-29.023','SPEC-29.024','SPEC-29.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0112', 'Data architecture', 'Data architecture: rules', 'SPEC-30 Data architecture', 1, 'backlog', false, 'bcc5c871',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 3 requirement(s) from SPEC-30 Data architecture.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0112' and r.ref = any (array['SPEC-30.001','SPEC-30.056','SPEC-30.057']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0113', 'Data architecture', 'Data architecture: At minimum, evaluate entities for', 'SPEC-30 Data architecture', 1, 'backlog', true, '9cee9687',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 54 requirement(s) from SPEC-30 Data architecture.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0113' and r.ref = any (array['SPEC-30.002','SPEC-30.003','SPEC-30.004','SPEC-30.005','SPEC-30.006','SPEC-30.007','SPEC-30.008','SPEC-30.009','SPEC-30.010','SPEC-30.011','SPEC-30.012','SPEC-30.013','SPEC-30.014','SPEC-30.015','SPEC-30.016','SPEC-30.017','SPEC-30.018','SPEC-30.019','SPEC-30.020','SPEC-30.021','SPEC-30.022','SPEC-30.023','SPEC-30.024','SPEC-30.025','SPEC-30.026','SPEC-30.027','SPEC-30.028','SPEC-30.029','SPEC-30.030','SPEC-30.031','SPEC-30.032','SPEC-30.033','SPEC-30.034','SPEC-30.035','SPEC-30.036','SPEC-30.037','SPEC-30.038','SPEC-30.039','SPEC-30.040','SPEC-30.041','SPEC-30.042','SPEC-30.043','SPEC-30.044','SPEC-30.045','SPEC-30.046','SPEC-30.047','SPEC-30.048','SPEC-30.049','SPEC-30.050','SPEC-30.051','SPEC-30.052','SPEC-30.053','SPEC-30.054','SPEC-30.055']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0114', 'Roles and permissions', 'Roles and permissions: Support configurable roles, initially including', 'SPEC-31 Roles and permissions', 1, 'backlog', false, '8b7e42a5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 14 requirement(s) from SPEC-31 Roles and permissions.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0114' and r.ref = any (array['SPEC-31.001','SPEC-31.002','SPEC-31.003','SPEC-31.004','SPEC-31.005','SPEC-31.006','SPEC-31.007','SPEC-31.008','SPEC-31.009','SPEC-31.010','SPEC-31.011','SPEC-31.012','SPEC-31.013','SPEC-31.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0115', 'Roles and permissions', 'Roles and permissions: rules', 'SPEC-31 Roles and permissions', 1, 'backlog', true, '8bdb6208',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 4 requirement(s) from SPEC-31 Roles and permissions.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0115' and r.ref = any (array['SPEC-31.015','SPEC-31.016','SPEC-31.017','SPEC-31.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0116', 'Process', 'Development strategy: rules', 'SPEC-32 Development strategy', 1, 'ready', true, '025628e6',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0116' and r.ref = any (array['SPEC-32.001','SPEC-32.002','SPEC-32.013','SPEC-32.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0117', 'Process', 'Development strategy: Before implementing', 'SPEC-32 Development strategy', 1, 'ready', true, '8fe73817',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0117' and r.ref = any (array['SPEC-32.003','SPEC-32.004','SPEC-32.005','SPEC-32.006','SPEC-32.007','SPEC-32.008','SPEC-32.009','SPEC-32.010','SPEC-32.011','SPEC-32.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0118', 'Release planning', 'V1 implementation priorities: rules', 'SPEC-33 V1 implementation priorities', 2, 'ready', false, 'e617e1bf',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0118' and r.ref = any (array['SPEC-33.001','SPEC-33.033']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0119', 'Release planning', 'V1 implementation priorities: Prioritize', 'SPEC-33 V1 implementation priorities', 1, 'ready', true, 'de3fdcbd',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0119' and r.ref = any (array['SPEC-33.002','SPEC-33.003','SPEC-33.004','SPEC-33.005','SPEC-33.006','SPEC-33.007','SPEC-33.008','SPEC-33.009','SPEC-33.010','SPEC-33.011','SPEC-33.012','SPEC-33.013','SPEC-33.014','SPEC-33.015','SPEC-33.016','SPEC-33.017','SPEC-33.018','SPEC-33.019','SPEC-33.020','SPEC-33.021','SPEC-33.022','SPEC-33.023','SPEC-33.024','SPEC-33.025','SPEC-33.026','SPEC-33.027','SPEC-33.028','SPEC-33.029','SPEC-33.030','SPEC-33.031','SPEC-33.032']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0120', 'Future integrations', 'V1 implementation priorities: Future development may include', 'SPEC-33 V1 implementation priorities', 3, 'backlog', false, '361f8e3b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 9 requirement(s) from SPEC-33 V1 implementation priorities.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0120' and r.ref = any (array['SPEC-33.034','SPEC-33.035','SPEC-33.036','SPEC-33.037','SPEC-33.038','SPEC-33.039','SPEC-33.040','SPEC-33.041','SPEC-33.042']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0121', 'Demo environment', 'Demonstration environment: rules', 'SPEC-34 Demonstration environment', 2, 'backlog', false, 'd262710b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 3 requirement(s) from SPEC-34 Demonstration environment.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0121' and r.ref = any (array['SPEC-34.001','SPEC-34.020','SPEC-34.021']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0122', 'Demo environment', 'Demonstration environment: Populate it with synthetic example data demonstrating', 'SPEC-34 Demonstration environment', 2, 'backlog', false, '8a5a90ad',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 18 requirement(s) from SPEC-34 Demonstration environment.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0122' and r.ref = any (array['SPEC-34.002','SPEC-34.003','SPEC-34.004','SPEC-34.005','SPEC-34.006','SPEC-34.007','SPEC-34.008','SPEC-34.009','SPEC-34.010','SPEC-34.011','SPEC-34.012','SPEC-34.013','SPEC-34.014','SPEC-34.015','SPEC-34.016','SPEC-34.017','SPEC-34.018','SPEC-34.019']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0123', 'Definition of done', 'Definition of done: A feature is complete when', 'SPEC-35 Definition of done', 1, 'ready', true, 'b4af674a',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0123' and r.ref = any (array['SPEC-35.001','SPEC-35.002','SPEC-35.003','SPEC-35.004','SPEC-35.005','SPEC-35.006','SPEC-35.007','SPEC-35.008','SPEC-35.009','SPEC-35.010','SPEC-35.011']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0124', 'Definition of done', 'Definition of done: rules', 'SPEC-35 Definition of done', 1, 'ready', false, '272b4e9f',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0124' and r.ref = any (array['SPEC-35.012','SPEC-35.013','SPEC-35.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0125', 'Process', 'Required initial response and execution: Identify', 'SPEC-36 Required initial response and execution', 1, 'ready', true, '1d6a49b4',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0125' and r.ref = any (array['SPEC-36.001','SPEC-36.002','SPEC-36.003','SPEC-36.004','SPEC-36.005','SPEC-36.006','SPEC-36.007']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0126', 'Process', 'Required initial response and execution: Then provide', 'SPEC-36 Required initial response and execution', 1, 'ready', true, '564fcef8',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0126' and r.ref = any (array['SPEC-36.008','SPEC-36.009','SPEC-36.010','SPEC-36.011','SPEC-36.012','SPEC-36.013','SPEC-36.014','SPEC-36.015','SPEC-36.016','SPEC-36.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0127', 'Process', 'Required initial response and execution: rules', 'SPEC-36 Required initial response and execution', 1, 'ready', true, '378c011d',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0127' and r.ref = any (array['SPEC-36.018','SPEC-36.019','SPEC-36.020','SPEC-36.021','SPEC-36.022','SPEC-36.023','SPEC-36.024','SPEC-36.025','SPEC-36.026','SPEC-36.027','SPEC-36.034','SPEC-36.035','SPEC-36.036','SPEC-36.037','SPEC-36.038']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0128', 'Process', 'Required initial response and execution: First', 'SPEC-36 Required initial response and execution', 1, 'ready', true, 'c56957e6',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0128' and r.ref = any (array['SPEC-36.028','SPEC-36.029','SPEC-36.030','SPEC-36.031','SPEC-36.032','SPEC-36.033']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0129', 'Release planning', 'Thin complete lifecycle: rules', 'AMD-OW-001 Thin complete lifecycle', 2, 'ready', false, 'e293ca40',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0129' and r.ref = any (array['AMD-OW-001.001']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0130', 'Release planning', 'Thin complete lifecycle: The initial lifecycle supports', 'AMD-OW-001 Thin complete lifecycle', 2, 'ready', false, '58a338f0',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0130' and r.ref = any (array['AMD-OW-001.002','AMD-OW-001.003','AMD-OW-001.004','AMD-OW-001.005','AMD-OW-001.006','AMD-OW-001.007','AMD-OW-001.008','AMD-OW-001.009','AMD-OW-001.010','AMD-OW-001.011','AMD-OW-001.012','AMD-OW-001.013','AMD-OW-001.014','AMD-OW-001.015','AMD-OW-001.016','AMD-OW-001.017','AMD-OW-001.018','AMD-OW-001.019','AMD-OW-001.020','AMD-OW-001.021','AMD-OW-001.022','AMD-OW-001.023','AMD-OW-001.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0131', 'Marketplace', 'Earlier enhancement marketplace: The marketplace generates revenue during discovery, proposal preparation, active development and ongoing relationships. Introduce a basic marketplace alongside the commercial and proposal engine', 'AMD-OW-002 Earlier enhancement marketplace', 1, 'backlog', true, '1cfa7197',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 11 requirement(s) from AMD-OW-002 Earlier enhancement marketplace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0131' and r.ref = any (array['AMD-OW-002.001','AMD-OW-002.002','AMD-OW-002.003','AMD-OW-002.004','AMD-OW-002.005','AMD-OW-002.006','AMD-OW-002.007','AMD-OW-002.008','AMD-OW-002.009','AMD-OW-002.010','AMD-OW-002.011']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0132', 'Blueprints', 'Blueprint capture from the first engagement: Lightweight blueprint records begin with the first engagement. Each record captures', 'AMD-OW-003 Blueprint capture from the first engagement', 2, 'backlog', false, 'd6b70476',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 15 requirement(s) from AMD-OW-003 Blueprint capture from the first engagement.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0132' and r.ref = any (array['AMD-OW-003.001','AMD-OW-003.002','AMD-OW-003.003','AMD-OW-003.004','AMD-OW-003.005','AMD-OW-003.006','AMD-OW-003.007','AMD-OW-003.008','AMD-OW-003.009','AMD-OW-003.010','AMD-OW-003.011','AMD-OW-003.012','AMD-OW-003.013','AMD-OW-003.014','AMD-OW-003.015']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0133', 'Blueprints', 'Blueprint capture from the first engagement: rules', 'AMD-OW-003 Blueprint capture from the first engagement', 1, 'backlog', true, '22d9f19f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from AMD-OW-003 Blueprint capture from the first engagement.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0133' and r.ref = any (array['AMD-OW-003.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0134', 'Security', 'Security and information integrity: Security acceptance criteria include', 'AMD-OW-004 Security and information integrity', 1, 'backlog', true, 'f0cf8163',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 14 requirement(s) from AMD-OW-004 Security and information integrity.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0134' and r.ref = any (array['AMD-OW-004.001','AMD-OW-004.002','AMD-OW-004.003','AMD-OW-004.004','AMD-OW-004.005','AMD-OW-004.006','AMD-OW-004.007','AMD-OW-004.008','AMD-OW-004.009','AMD-OW-004.010','AMD-OW-004.011','AMD-OW-004.012','AMD-OW-004.013','AMD-OW-004.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0135', 'Finance', 'Financial visibility: Company-wide financial reporting is readily accessible, not buried in settings. The founder can quickly understand', 'AMD-OW-005 Financial visibility', 2, 'backlog', false, 'f4b1fe12',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 9 requirement(s) from AMD-OW-005 Financial visibility.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0135' and r.ref = any (array['AMD-OW-005.001','AMD-OW-005.002','AMD-OW-005.003','AMD-OW-005.004','AMD-OW-005.005','AMD-OW-005.006','AMD-OW-005.007','AMD-OW-005.008','AMD-OW-005.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0136', 'Design system', 'Visual development workflow: Preserve', 'AMD-OW-006 Visual development workflow', 1, 'backlog', false, '3bccc4dd',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 6 requirement(s) from AMD-OW-006 Visual development workflow.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0136' and r.ref = any (array['AMD-OW-006.001','AMD-OW-006.002','AMD-OW-006.003','AMD-OW-006.004','AMD-OW-006.005','AMD-OW-006.006']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0137', 'Design system', 'Visual development workflow: rules', 'AMD-OW-006 Visual development workflow', 1, 'backlog', false, 'd62c5282',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-OW-006 Visual development workflow.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0137' and r.ref = any (array['AMD-OW-006.007']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0138', 'Commercial', 'Commercial licensing and maintenance: Studio intellectual property remains owned by the studio. Clearly distinguish', 'AMD-OW-007 Commercial licensing and maintenance', 2, 'backlog', false, '627f2925',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 6 requirement(s) from AMD-OW-007 Commercial licensing and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0138' and r.ref = any (array['AMD-OW-007.001','AMD-OW-007.002','AMD-OW-007.003','AMD-OW-007.004','AMD-OW-007.005','AMD-OW-007.006']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0139', 'Commercial', 'Commercial licensing and maintenance: rules', 'AMD-OW-007 Commercial licensing and maintenance', 2, 'backlog', false, '3f6e2ad7',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 1 requirement(s) from AMD-OW-007 Commercial licensing and maintenance.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0139' and r.ref = any (array['AMD-OW-007.007']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0140', 'Decisions', 'Founder decision response: rules', 'AMD-FD-001 Founder decision response', 1, 'ready', true, '554a2752',
  null,
  'Standing principle from the specification. It applies to every task; it is never "done".'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0140' and r.ref = any (array['AMD-FD-001.001','AMD-FD-001.002','AMD-FD-001.003','AMD-FD-001.004','AMD-FD-001.005','AMD-FD-001.006','AMD-FD-001.007','AMD-FD-001.008']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0141', 'Product Development', 'Self-managed product development: Internal product management', 'AMD-FA-001 Self-managed product development', 1, 'backlog', false, '67a975b1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 6 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0141' and r.ref = any (array['AMD-FA-001.001','AMD-FA-001.002','AMD-FA-001.003','AMD-FA-001.004','AMD-FA-001.005','AMD-FA-001.006']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0142', 'Product Development', 'Self-managed product development: Master development backlog', 'AMD-FA-001 Self-managed product development', 1, 'backlog', false, '4e350932',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 3 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0142' and r.ref = any (array['AMD-FA-001.007','AMD-FA-001.008','AMD-FA-001.009']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0143', 'Supplementary', 'Conditional questionnaire logic', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '22f46d75',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0143' and r.ref = any (array['AMD-FA-001.010']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0144', 'Supplementary', 'Industry-specific questionnaire templates', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'a70adff6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0144' and r.ref = any (array['AMD-FA-001.011']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0145', 'Supplementary', 'Meeting scheduling, agendas, notes and decisions', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '1bf0bc05',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0145' and r.ref = any (array['AMD-FA-001.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0146', 'Supplementary', 'AI-generated discovery briefings', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '493616e2',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0146' and r.ref = any (array['AMD-FA-001.013']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0147', 'Supplementary', 'Lead follow-up reminders', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '68bc5f1e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0147' and r.ref = any (array['AMD-FA-001.014']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0148', 'Supplementary', 'Upsell identification', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '9291c535',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0148' and r.ref = any (array['AMD-FA-001.015']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0149', 'Supplementary', 'Customer ROI calculators', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'ac638cfe',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0149' and r.ref = any (array['AMD-FA-001.016']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0150', 'Supplementary', 'Project profitability calculations', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '790a96a1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0150' and r.ref = any (array['AMD-FA-001.017']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0151', 'Supplementary', 'Estimated versus actual labor costs', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '29783911',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0151' and r.ref = any (array['AMD-FA-001.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0152', 'Supplementary', 'Discount authorization', 'AMD-FA-001 Self-managed product development', 1, 'backlog', true, '91a26fdb',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0152' and r.ref = any (array['AMD-FA-001.019']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0153', 'Supplementary', 'Recurring revenue projections', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'd6aeef50',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0153' and r.ref = any (array['AMD-FA-001.020']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0154', 'Supplementary', 'Hosting agreements and billing', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '23cdf20f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.3.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0154' and r.ref = any (array['AMD-FA-001.021']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0155', 'Supplementary', 'Proposal and invoice PDF generation', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '5329063d',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0155' and r.ref = any (array['AMD-FA-001.022']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0156', 'Supplementary', 'Advanced payment milestone management', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'c5421ef5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0156' and r.ref = any (array['AMD-FA-001.023']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0157', 'Supplementary', 'Task dependencies and lifecycle gates', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '75b4e736',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0157' and r.ref = any (array['AMD-FA-001.024']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0158', 'Supplementary', 'Requirements-to-test traceability', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'a08ad533',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0158' and r.ref = any (array['AMD-FA-001.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0159', 'Supplementary', 'Prompt revision history', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'ec9b9d22',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0159' and r.ref = any (array['AMD-FA-001.026']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0160', 'Supplementary', 'Engineering assignment management', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '637d66f5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0160' and r.ref = any (array['AMD-FA-001.027']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0161', 'Supplementary', 'GitHub repository and branch references', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '548222c9',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0161' and r.ref = any (array['AMD-FA-001.028']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0162', 'Supplementary', 'Development evidence', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '8280c555',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0162' and r.ref = any (array['AMD-FA-001.029']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0163', 'Supplementary', 'Defect management', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'e052cad1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0163' and r.ref = any (array['AMD-FA-001.030']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0164', 'Supplementary', 'Time tracking', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '974a5f6b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0164' and r.ref = any (array['AMD-FA-001.031']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0165', 'Supplementary', 'Customer document libraries', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '0a29a183',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0165' and r.ref = any (array['AMD-FA-001.032']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0166', 'Supplementary', 'Notification center and email notifications', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '5666daca',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0166' and r.ref = any (array['AMD-FA-001.033']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0167', 'Supplementary', 'Meeting requests', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '00cfa316',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0167' and r.ref = any (array['AMD-FA-001.034']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0168', 'Supplementary', 'Revision-specific approval history', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '8b35535b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0168' and r.ref = any (array['AMD-FA-001.035']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0169', 'Supplementary', 'Post-launch application dashboards', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '76f8a516',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0169' and r.ref = any (array['AMD-FA-001.036']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0170', 'Supplementary', 'Company-wide calendar', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '6f71fc85',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0170' and r.ref = any (array['AMD-FA-001.037']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0171', 'Supplementary', 'Centralized action center', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'b0ded56e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.2.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0171' and r.ref = any (array['AMD-FA-001.038']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0172', 'Supplementary', 'Employee and contractor management', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'eb277bb6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0172' and r.ref = any (array['AMD-FA-001.039']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0173', 'Supplementary', 'Workload and capacity planning', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'c9f40549',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0173' and r.ref = any (array['AMD-FA-001.040']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0174', 'Supplementary', 'Business expense tracking', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '657b3792',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0174' and r.ref = any (array['AMD-FA-001.041']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0175', 'Supplementary', 'Maintenance renewal reminders', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'be57b2ed',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0175' and r.ref = any (array['AMD-FA-001.042']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0176', 'Supplementary', 'Maintenance hour consumption', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'a760ff2a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0176' and r.ref = any (array['AMD-FA-001.043']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0177', 'Supplementary', 'Warranty and billable work classification', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '00ec6fc1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0177' and r.ref = any (array['AMD-FA-001.044']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0178', 'Supplementary', 'Configurable studio branding', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'c12a6e46',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0178' and r.ref = any (array['AMD-FA-001.045']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0179', 'Supplementary', 'Standard lifecycle automations', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'd7afe405',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.4.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0179' and r.ref = any (array['AMD-FA-001.046']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0180', 'Supplementary', 'Reusable blueprint creation and engagement initialization', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'bc897bd1',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '1.0.0'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0180' and r.ref = any (array['AMD-FA-001.047']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0181', 'Supplementary', 'Advanced automation configuration', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'b9c84aa5',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0181' and r.ref = any (array['AMD-FA-001.048']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0182', 'Supplementary', 'Payment processing integrations', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'cfcff703',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0182' and r.ref = any (array['AMD-FA-001.049']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0183', 'Supplementary', 'Electronic signature integrations', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '4ed9e102',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0183' and r.ref = any (array['AMD-FA-001.050']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0184', 'Supplementary', 'AI engineering agent dispatch', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'fe131da7',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0184' and r.ref = any (array['AMD-FA-001.051']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0185', 'Supplementary', 'Automated deployment and blueprint replication', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, 'd9f618f2',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0185' and r.ref = any (array['AMD-FA-001.052']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0186', 'Supplementary', 'Accounting integrations', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '2d0d1452',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0186' and r.ref = any (array['AMD-FA-001.053']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0187', 'Supplementary', 'Advanced financial forecasting', 'AMD-FA-001 Self-managed product development', 3, 'backlog', false, '4ce203bb',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 1 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0187' and r.ref = any (array['AMD-FA-001.054']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0188', 'Product Development', 'Self-managed product development: Development task records / Each development item supports', 'AMD-FA-001 Self-managed product development', 1, 'backlog', true, '534ae30b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 21 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0188' and r.ref = any (array['AMD-FA-001.055','AMD-FA-001.056','AMD-FA-001.057','AMD-FA-001.058','AMD-FA-001.059','AMD-FA-001.060','AMD-FA-001.061','AMD-FA-001.062','AMD-FA-001.063','AMD-FA-001.064','AMD-FA-001.065','AMD-FA-001.066','AMD-FA-001.067','AMD-FA-001.068','AMD-FA-001.069','AMD-FA-001.070','AMD-FA-001.071','AMD-FA-001.072','AMD-FA-001.073','AMD-FA-001.074','AMD-FA-001.075']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0189', 'Product Development', 'Self-managed product development: Available Time', 'AMD-FA-001 Self-managed product development', 1, 'backlog', false, '63d6d960',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 5 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0189' and r.ref = any (array['AMD-FA-001.076','AMD-FA-001.077','AMD-FA-001.078','AMD-FA-001.079','AMD-FA-001.080']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0190', 'Product Development', 'Self-managed product development: Development prompt generation / Prompts are built from', 'AMD-FA-001 Self-managed product development', 1, 'backlog', true, 'e38483e7',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 10 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0190' and r.ref = any (array['AMD-FA-001.081','AMD-FA-001.082','AMD-FA-001.083','AMD-FA-001.084','AMD-FA-001.085','AMD-FA-001.086','AMD-FA-001.087','AMD-FA-001.088','AMD-FA-001.089','AMD-FA-001.090']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0191', 'Product Development', 'Self-managed product development: Release management', 'AMD-FA-001 Self-managed product development', 1, 'backlog', false, '03d65ee6',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 2 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0191' and r.ref = any (array['AMD-FA-001.091','AMD-FA-001.092']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0192', 'Product Development', 'Self-managed product development: Minimum for the first release of this workspace', 'AMD-FA-001 Self-managed product development', 1, 'backlog', false, '4b8fe88f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 8 requirement(s) from AMD-FA-001 Self-managed product development.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0192' and r.ref = any (array['AMD-FA-001.093','AMD-FA-001.094','AMD-FA-001.095','AMD-FA-001.096','AMD-FA-001.097','AMD-FA-001.098','AMD-FA-001.099','AMD-FA-001.100']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0193', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: Studio Knowledge Core / A centralized, versioned knowledge repository supporting', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 1, 'backlog', true, '5942a774',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 11 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0193' and r.ref = any (array['AMD-FA-002.001','AMD-FA-002.002','AMD-FA-002.003','AMD-FA-002.004','AMD-FA-002.005','AMD-FA-002.006','AMD-FA-002.007','AMD-FA-002.008','AMD-FA-002.009','AMD-FA-002.010','AMD-FA-002.011']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0194', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: Studio Knowledge Core', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 1, 'backlog', true, 'a7e070e4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 1 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0194' and r.ref = any (array['AMD-FA-002.012']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0195', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: Context-aware assignment generation', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 1, 'backlog', false, 'a6136a1b',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 6 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0195' and r.ref = any (array['AMD-FA-002.013','AMD-FA-002.014','AMD-FA-002.015','AMD-FA-002.016','AMD-FA-002.017','AMD-FA-002.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0196', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: AI integration architecture', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 3, 'backlog', true, '3768d369',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 4 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0196' and r.ref = any (array['AMD-FA-002.019','AMD-FA-002.020','AMD-FA-002.021','AMD-FA-002.022']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0197', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: First-release requirements for this amendment', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 1, 'backlog', false, '817e880a',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 8 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0197' and r.ref = any (array['AMD-FA-002.023','AMD-FA-002.024','AMD-FA-002.025','AMD-FA-002.026','AMD-FA-002.027','AMD-FA-002.028','AMD-FA-002.029','AMD-FA-002.030']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0198', 'Knowledge Core', 'AI connectivity and Studio Knowledge Core: Security', 'AMD-FA-002 AI connectivity and Studio Knowledge Core', 1, 'backlog', true, 'fea5f78f',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 3 requirement(s) from AMD-FA-002 AI connectivity and Studio Knowledge Core.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0198' and r.ref = any (array['AMD-FA-002.031','AMD-FA-002.032','AMD-FA-002.033']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0199', 'Intelligence workspace', 'Native AI Intelligence Workspace: Intended capabilities', 'AMD-FA-003 Native AI Intelligence Workspace', 3, 'backlog', true, '247e4df4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 13 requirement(s) from AMD-FA-003 Native AI Intelligence Workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0199' and r.ref = any (array['AMD-FA-003.001','AMD-FA-003.002','AMD-FA-003.003','AMD-FA-003.004','AMD-FA-003.005','AMD-FA-003.006','AMD-FA-003.007','AMD-FA-003.008','AMD-FA-003.009','AMD-FA-003.010','AMD-FA-003.011','AMD-FA-003.012','AMD-FA-003.013']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0200', 'Intelligence workspace', 'Native AI Intelligence Workspace: Architectural direction', 'AMD-FA-003 Native AI Intelligence Workspace', 3, 'backlog', true, 'd988f066',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 5 requirement(s) from AMD-FA-003 Native AI Intelligence Workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0200' and r.ref = any (array['AMD-FA-003.014','AMD-FA-003.015','AMD-FA-003.016','AMD-FA-003.017','AMD-FA-003.018']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0201', 'Intelligence workspace', 'Native AI Intelligence Workspace: Backlog items (not in the first release)', 'AMD-FA-003 Native AI Intelligence Workspace', 2, 'backlog', true, '935adbc3',
  (select r.id from releases r where r.workspace_id = w.id and r.version = 'later'),
  'Covers 12 requirement(s) from AMD-FA-003 Native AI Intelligence Workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0201' and r.ref = any (array['AMD-FA-003.019','AMD-FA-003.020','AMD-FA-003.021','AMD-FA-003.022','AMD-FA-003.023','AMD-FA-003.024','AMD-FA-003.025','AMD-FA-003.026','AMD-FA-003.027','AMD-FA-003.028','AMD-FA-003.029','AMD-FA-003.030']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0202', 'Design system', 'Modular visual workspace: Visual language', 'AMD-FA-004 Modular visual workspace', 1, 'backlog', false, 'edaff245',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 5 requirement(s) from AMD-FA-004 Modular visual workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0202' and r.ref = any (array['AMD-FA-004.001','AMD-FA-004.002','AMD-FA-004.003','AMD-FA-004.004','AMD-FA-004.005']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0203', 'Design system', 'Modular visual workspace: Component library', 'AMD-FA-004 Modular visual workspace', 2, 'backlog', false, '4921710e',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 20 requirement(s) from AMD-FA-004 Modular visual workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0203' and r.ref = any (array['AMD-FA-004.006','AMD-FA-004.007','AMD-FA-004.008','AMD-FA-004.009','AMD-FA-004.010','AMD-FA-004.011','AMD-FA-004.012','AMD-FA-004.013','AMD-FA-004.014','AMD-FA-004.015','AMD-FA-004.016','AMD-FA-004.017','AMD-FA-004.018','AMD-FA-004.019','AMD-FA-004.020','AMD-FA-004.021','AMD-FA-004.022','AMD-FA-004.023','AMD-FA-004.024','AMD-FA-004.025']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, 'DEV-0204', 'Design system', 'Modular visual workspace: Screens', 'AMD-FA-004 Modular visual workspace', 1, 'backlog', false, '2dca36d4',
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'),
  'Covers 9 requirement(s) from AMD-FA-004 Modular visual workspace.'
from _ws w on conflict do nothing;
insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = 'DEV-0204' and r.ref = any (array['AMD-FA-004.026','AMD-FA-004.027','AMD-FA-004.028','AMD-FA-004.029','AMD-FA-004.030','AMD-FA-004.031','AMD-FA-004.032','AMD-FA-004.033','AMD-FA-004.034']) on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-01', 'Platform', 'Repository, verbatim spec, amendments, decision log and generated backlog', 'SPEC-36, AMD-FA-001', 1, 5, 'review', null, 60, 10, 'Spec in docs/MASTER_SPECIFICATION.md matches the founder''s text. Backlog generator reports every requirement in exactly one task.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: repository, verbatim spec, amendments, decision log and generated backlog. Built from SPEC-36, AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-02', 'Platform', 'Platform schema: people, organizations, workspaces, branding, audit log, outbox', 'SPEC-3, SPEC-30, SPEC-31, AMD-OW-004', 1, 5, 'review', null, 180, 0, 'Migrations build a fresh database. Workspaces enforce engagement-has-organization and product-has-none. Audit rows are written for every change with secrets redacted.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: platform schema: people, organizations, workspaces, branding, audit log, outbox. Built from SPEC-3, SPEC-30, SPEC-31, AMD-OW-004.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-03', 'Product Development', 'Development engines schema: requirements, tasks, dependencies, evidence, approvals, releases', 'AMD-FA-001, SPEC-18, SPEC-12', 1, 5, 'review', null, 240, 0, 'A task can''t reach Accepted without verified evidence and founder acceptance, or Released without a verified release. Dependency cycles are rejected. Approvals can''t be edited or deleted.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: development engines schema: requirements, tasks, dependencies, evidence, approvals, releases. Built from AMD-FA-001, SPEC-18, SPEC-12.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-04', 'Knowledge Core', 'Knowledge Core, agents, templates, assignments and AI record schema', 'AMD-FA-002, AMD-FA-003', 1, 5, 'review', null, 240, 0, 'Knowledge revisions are immutable and versioned; only founder or admin approve; restricted records are founder or admin only. Assignments freeze their text and context manifest. Agent results become unverified evidence.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: knowledge Core, agents, templates, assignments and AI record schema. Built from AMD-FA-002, AMD-FA-003.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-05', 'Security', 'Policy and integrity test suite', 'AMD-OW-004', 1, 5, 'review', null, 180, 0, 'Automated tests prove: customers can''t read, write or delete another organization''s rows; customers never see internal products, tasks, knowledge or assignments; contractors see only assigned workspaces; status, approval and immutability rules hold.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: policy and integrity test suite. Built from AMD-OW-004.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-06', 'Platform', 'Next.js app scaffold, tooling and CI', 'SPEC-32', 1, 5, 'review', null, 120, 0, 'Typecheck, lint and tests run in CI on every push. The app runs locally against the dev database.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: next.js app scaffold, tooling and CI. Built from SPEC-32.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-07', 'Design system', 'Design system and component gallery', 'SPEC-29, AMD-OW-006', 1, 5, 'review', null, 240, 60, 'Gallery page shows type scale, color tokens in light and dark, buttons, inputs, tables, status chips, dialogs and empty states. Founder approves it on desktop and phone.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: design system and component gallery. Built from SPEC-29, AMD-OW-006.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-08', 'Platform', 'Sign-in, invitations, staff MFA and step-up verification', 'SPEC-3, AMD-FD-001', 1, 5, 'backlog', null, 300, 20, 'Staff can''t reach the Command Center without MFA. Invites are single-use and expire in 7 days. Founder acceptance requires an MFA-verified session.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: sign-in, invitations, staff MFA and step-up verification. Built from SPEC-3, AMD-FD-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-09', 'Shell and navigation', 'Command Center shell with Product Development and Knowledge navigation', 'SPEC-5, AMD-FA-001', 1, 5, 'review', null, 180, 20, 'Every nav item routes to a working page or a clearly labeled not-yet-built page. No dead buttons.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: command Center shell with Product Development and Knowledge navigation. Built from SPEC-5, AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-10', 'Product Development', 'Backlog view: all tasks, filters, priority and release grouping', 'AMD-FA-001', 1, 5, 'review', null, 240, 15, 'Shows every task with status, priority, module, release and estimates. Filters by status, module, release, security-critical and readiness. Priority changes save and are audited.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: backlog view: all tasks, filters, priority and release grouping. Built from AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-11', 'Product Development', 'Task detail: edit, dependencies, estimates, code references, evidence, status', 'AMD-FA-001', 1, 5, 'review', null, 300, 15, 'All task fields editable. Status changes that break a rule show the rule in plain words. Evidence can be added; verification records who verified. Requirements linked to the task are listed with their source lines.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: task detail: edit, dependencies, estimates, code references, evidence, status. Built from AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-12', 'Product Development', 'Available Time: recommend work that fits your time', 'AMD-FA-001', 1, 5, 'review', null, 120, 15, 'Choose 15 min, 30 min, 1 h, 2 h, 4 h or custom. Recommendations exclude blocked tasks and tasks with unfinished dependencies, show founder and engineering time separately, and open the task with Generate Assignment one click away.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: available Time: recommend work that fits your time. Built from AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-13', 'Knowledge Core', 'Knowledge Core screens: records, revisions, approval, sensitivity', 'AMD-FA-002', 1, 5, 'review', null, 300, 30, 'Create records and revisions, approve or reject drafts, see history. AI-generated and draft content is labeled distinctly from approved content.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: knowledge Core screens: records, revisions, approval, sensitivity. Built from AMD-FA-002.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-14', 'Knowledge Core', 'Generate Assignment: recipient templates, context selection, export, history, manual results', 'AMD-FA-002, SPEC-19', 1, 5, 'review', null, 360, 30, 'From any task: pick OVERWATCH, Claude Code, Codex or custom; include or exclude each context record; copy or download as Markdown or JSON. Restricted records are excluded unless explicitly included. Every generated assignment is saved with its exact context revisions. Pasted results become unverified evidence.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: generate Assignment: recipient templates, context selection, export, history, manual results. Built from AMD-FA-002, SPEC-19.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-15', 'Product Development', 'Releases: versions, changelog, known limitations, deployment verification', 'AMD-FA-001', 1, 5, 'review', null, 180, 15, 'A release can''t be marked released until a person verifies the deployment. The changelog lists accepted tasks in the release.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: releases: versions, changelog, known limitations, deployment verification. Built from AMD-FA-001.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-16', 'Platform', 'Branding settings: studio name, logo, portal identity, email sender and domain', 'AMD-FD-001, D-28', 1, 5, 'review', null, 90, 10, 'Changing branding in Settings changes the app with no code change. Only founder or admin can edit it.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: branding settings: studio name, logo, portal identity, email sender and domain. Built from AMD-FD-001, D-28.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-17', 'Platform', 'Free-tier Supabase and Vercel setup with separated environments', 'AMD-OW-004, AMD-OW-006, D-21', 1, 5, 'blocked', 'Needs the founder to create free Supabase and Vercel accounts', 60, 45, 'Dev and staging databases exist on the free tier. Preview deploys per branch. No key works in two environments. No paid plan.', true,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: free-tier Supabase and Vercel setup with separated environments. Built from AMD-OW-004, AMD-OW-006, D-21.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-18', 'Platform', 'Seed import and production bootstrap script', 'SPEC-34', 1, 5, 'review', null, 90, 10, 'Dev gets synthetic users and the Ridgeline demo. Production bootstrap loads only the Studio OS product, backlog, agents, templates and knowledge, with no synthetic users.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: seed import and production bootstrap script. Built from SPEC-34.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-20', 'Design system', 'Modular visual workspace: bento cells, dark Command Center, signature Available Time', 'AMD-FA-004', 1, 5, 'review', null, 600, 45, 'Command Center, product workspace (overview, board, list), task workspace, Available Time, assignment builder and Knowledge library use the bento cell library on real data only. Provisional estimates can be proposed in bulk and are flagged. Works on desktop and phone. All existing tests still pass.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: modular visual workspace: bento cells, dark Command Center, signature Available Time. Built from AMD-FA-004.'
from _ws w on conflict do nothing;
insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, 'S1-19', 'Product Development', 'Founder walkthrough and acceptance of S1', 'AMD-FA-001', 1, 5, 'backlog', null, 0, 90, 'Founder runs the S1 checklist on a preview link and records acceptance per task.', false,
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), 'Part of S1, the self-hosting release: founder walkthrough and acceptance of S1. Built from AMD-FA-001.'
from _ws w on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-02' and b.ref = 'S1-01' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-03' and b.ref = 'S1-02' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-04' and b.ref = 'S1-02' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-05' and b.ref = 'S1-02' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-05' and b.ref = 'S1-03' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-05' and b.ref = 'S1-04' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-06' and b.ref = 'S1-01' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-07' and b.ref = 'S1-06' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-08' and b.ref = 'S1-06' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-08' and b.ref = 'S1-17' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-09' and b.ref = 'S1-07' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-10' and b.ref = 'S1-09' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-10' and b.ref = 'S1-03' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-11' and b.ref = 'S1-10' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-12' and b.ref = 'S1-11' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-13' and b.ref = 'S1-09' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-13' and b.ref = 'S1-04' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-14' and b.ref = 'S1-11' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-14' and b.ref = 'S1-13' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-15' and b.ref = 'S1-11' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-16' and b.ref = 'S1-09' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-18' and b.ref = 'S1-03' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-18' and b.ref = 'S1-04' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-20' and b.ref = 'S1-07' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-10' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-11' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-12' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-13' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-14' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-15' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-16' on conflict do nothing;
insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = 'S1-19' and b.ref = 'S1-20' on conflict do nothing;
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): Spec committed verbatim to docs/MASTER_SPECIFICATION.md. scripts/build-backlog.mjs: 1,421 requirements in 201 tasks, coverage check passed.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-01';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): npm run test:db: 23 of 23 policy and integrity tests pass (cross-organization read/write/delete, customer and contractor scope, status, approval and immutability rules).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-02';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): npm run test:db: 23 of 23 policy and integrity tests pass (cross-organization read/write/delete, customer and contractor scope, status, approval and immutability rules).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-03';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): npm run test:db: 23 of 23 policy and integrity tests pass (cross-organization read/write/delete, customer and contractor scope, status, approval and immutability rules).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-04';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): npm run test:db: 23 of 23 policy and integrity tests pass (cross-organization read/write/delete, customer and contractor scope, status, approval and immutability rules).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-05';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): next build succeeds; tsc --noEmit clean; app runs locally against the dev database. CI workflow not yet added.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-06';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): Component gallery at /studio/gallery, screenshotted in light and dark. Waiting on founder design approval.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-07';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-07';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-09';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-10';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-11';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-12';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-13';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-14';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): Releases page built: changelog, limitations, deployment verification form. Not yet exercised by the walkthrough.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-15';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): tests/e2e/walkthrough.mjs: 13 of 13 browser steps pass against the dev server (founder, contractor and customer sessions; desktop, phone, light and dark).', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-16';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): supabase/seed.sql (dev) and supabase/bootstrap/product.sql (production, no synthetic users) generated by scripts/build-seed.mjs.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-18';
insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', 'Claude (build session): Redesign built on the existing schema and actions. npm run test:db: 24 of 24 pass (adds provisional-estimate test). scripts/e2e.sh: 13 of 13 browser steps pass, with screenshots of every redesigned screen on desktop and phone.', 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = 'S1-20';
insert into task_code_refs (workspace_id, task_id, kind, value, url) select workspace_id, id, 'repository', 'natethomasltd-cloud/studio-os', 'https://github.com/natethomasltd-cloud/studio-os' from tasks where workspace_id = (select id from _ws) and ref like 'S1-%';
insert into ai_agents (name, recipient_kind, description) values ('OVERWATCH', 'overwatch_chatgpt', 'ChatGPT-based chief of staff: strategic review, requirements refinement and prompt preparation.') on conflict (name) do nothing;
insert into ai_agents (name, recipient_kind, description) values ('Claude Code', 'claude_code', 'Architecture and implementation.') on conflict (name) do nothing;
insert into ai_agents (name, recipient_kind, description) values ('Codex', 'codex', 'Engineering, independent review, testing and verification.') on conflict (name) do nothing;
insert into prompt_templates (recipient_kind, name, purpose, body) values ('claude_code', 'Default assignment', 'Development assignment generated from a task', '# Assignment {{assignment_ref}} — {{task_ref}}: {{task_title}}

**Recipient:** Claude Code (architecture and implementation)
**Product:** {{product_name}} · **Module:** {{task_module}} · **Priority:** P{{task_priority}}{{security_flag}}

## The job

{{task_description}}

## Why it matters

{{task_justification}}

## Acceptance criteria

{{acceptance_criteria}}

## Requirements this covers

{{requirements}}

## Depends on

{{dependencies}}

## Standards and decisions that apply

{{context}}

## Rules for this assignment

- Work in the `{{repository}}` repository on a branch named `{{branch_suggestion}}`.
- Database changes go in a new migration; never edit an applied migration.
- Every table gets row-level security and a test proving cross-organization reads, writes and deletes fail.
- No secrets in code, logs, tests or this conversation. No paid services.
- Don''t mark anything done. Report what you built, the commands you ran and their real output. A person verifies.

## Report back with

1. Summary of what changed and why.
2. Branch, commits and pull request link.
3. Test commands run and their output (paste it; don''t summarize a failure as a pass).
4. Screenshots or preview links for anything visual.
5. Anything left undone, and why.
') on conflict do nothing;
insert into prompt_templates (recipient_kind, name, purpose, body) values ('codex', 'Default assignment', 'Development assignment generated from a task', '# Assignment {{assignment_ref}} — {{task_ref}}: {{task_title}}

**Recipient:** Codex (engineering, independent review, testing and verification)
**Product:** {{product_name}} · **Module:** {{task_module}} · **Priority:** P{{task_priority}}{{security_flag}}

## What to verify or build

{{task_description}}

## Acceptance criteria to check, one by one

{{acceptance_criteria}}

## Requirements in scope

{{requirements}}

## Depends on

{{dependencies}}

## Standards and decisions that apply

{{context}}

## How to work

- Repository: `{{repository}}`. Review before you change anything; if you change code, use a branch named `{{branch_suggestion}}`.
- Try to break it: cross-organization access, missing validation, duplicate side effects on retry, edits to approved records.
- No secrets, no paid services, no production data.

## Report back with

1. Each acceptance criterion: pass or fail, with the evidence (command and output, or screenshot).
2. Defects found, each with steps to reproduce and severity.
3. Any change you made, with branch and commit references.
') on conflict do nothing;
insert into prompt_templates (recipient_kind, name, purpose, body) values ('overwatch_chatgpt', 'Default assignment', 'Development assignment generated from a task', '# Review request {{assignment_ref}} — {{task_ref}}: {{task_title}}

**Recipient:** OVERWATCH (strategic review, requirements refinement, prompt preparation)
**Product:** {{product_name}} · **Module:** {{task_module}} · **Priority:** P{{task_priority}}{{security_flag}}

## The task as written

{{task_description}}

## Why it exists

{{task_justification}}

## Current acceptance criteria

{{acceptance_criteria}}

## Source requirements

{{requirements}}

## Dependencies

{{dependencies}}

## Approved context

{{context}}

## What I need from you

1. Is the scope right for one task? Split or merge it if not.
2. Are the acceptance criteria testable and complete? Rewrite any that aren''t.
3. Anything that conflicts with an approved decision above? Name the decision.
4. If it''s ready, draft the implementation assignment for Claude Code or Codex.

Mark anything you add as a recommendation. Founder decisions above are approved and stand unless the founder changes them.
') on conflict do nothing;
insert into prompt_templates (recipient_kind, name, purpose, body) values ('custom', 'Default assignment', 'Development assignment generated from a task', '# Assignment {{assignment_ref}} — {{task_ref}}: {{task_title}}

**Product:** {{product_name}} · **Module:** {{task_module}} · **Priority:** P{{task_priority}}{{security_flag}}

## Task

{{task_description}}

## Acceptance criteria

{{acceptance_criteria}}

## Requirements

{{requirements}}

## Dependencies

{{dependencies}}

## Context

{{context}}

## Report back with

What you did, the evidence for each acceptance criterion, and anything left undone.
') on conflict do nothing;
with rec as (insert into knowledge_records (workspace_id, category, title, source, sensitivity) select id, 'product_spec', 'Master specification', 'docs/MASTER_SPECIFICATION.md', 'confidential' from _ws returning id)
insert into knowledge_revisions (record_id, body, origin, status) select id, '# MASTER DEVELOPMENT DIRECTIVE — STUDIO OS

## 1. Executive overview

Act as a senior software architect, full-stack engineer, enterprise product designer, security engineer and business systems analyst.

Design and build a comprehensive software development operating system, temporarily named **Studio OS**.

Studio OS will be the operational foundation of a productized custom software development company that builds, delivers, maintains and expands bespoke business applications.

The company''s commercial model consists of:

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

- Domino''s Pizza Tracker for customer-facing project visibility.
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

Take inspiration from the Domino''s Pizza Tracker, but create a sophisticated, professional enterprise software experience.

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

Do not transfer confidential customer information, proprietary customer assets or customer data into another organization''s deployment.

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

The navigation should adapt to the customer''s lifecycle stage.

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
', 'imported', 'approved' from rec;
with rec as (insert into knowledge_records (workspace_id, category, title, source, sensitivity) select id, 'product_spec', 'Approved amendments', 'docs/AMENDMENTS.md', 'confidential' from _ws returning id)
insert into knowledge_revisions (record_id, body, origin, status) select id, '# Approved Amendments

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
- Conversational intelligence is separate from engineering execution; a model''s reply is not a completed engineering assignment.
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
', 'imported', 'approved' from rec;
with rec as (insert into knowledge_records (workspace_id, category, title, source, sensitivity) select id, 'decision', 'Decision log', 'docs/DECISIONS.md', 'confidential' from _ws returning id)
insert into knowledge_revisions (record_id, body, origin, status) select id, '# Decision Log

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
| D-08 | Base44 is a design sketchpad, not the system of record for Studio OS | Base44 can''t enforce the integrity rules | Approved (OVERWATCH) |
| D-09 | Delivered customer code is licensed, never sold; studio keeps all IP | Founder decision | Approved |
| D-10 | Customer apps built on Base44 or the coded stack, chosen per job | Founder decision | Approved |
| D-11 | Maintenance plans exclude hosting; hosting billed separately | Founder decision (see D-26) | Approved |
| D-12 | Internal-only data in tables customers can''t read at all | Row policies don''t hide columns | Approved (OVERWATCH) |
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
| D-34 | **AI is provider-independent and Studio OS owns the records.** Schema includes agents, conversations, messages, action proposals and AI usage from S1; no provider is called until a paid API is approved. A model''s reply never completes an engineering task; agents propose, people approve. | AMD-FA-002, AMD-FA-003, without refactoring later | Proposed |
| D-35 | **Data access runs as the signed-in user.** The app connects to Postgres and, inside each transaction, switches to role `authenticated` with the user''s claims, so row-level security governs every screen. The pool is private to `src/lib/db.ts`; no request path runs privileged queries. Works the same on Supabase and plain Postgres (portable to Azure). | One security boundary, tested once (AMD-OW-004) | Proposed |
| D-36 | **Development sign-in uses synthetic users and is impossible in production builds.** Supabase Auth with MFA replaces it in S1-08 once the free-tier project exists. | Build and review now without real accounts | Proposed |
| D-37 | **Dashboards are bento grids defined as data.** Each page lists its cells and sizes in `src/lib/layouts.ts`; cells are self-contained components on shared semantic tokens. Per-user layouts later store that list, with no change to cells. | AMD-FA-004 customization without rework | Proposed |
| D-38 | **Two themes, one token set.** Command Center dark by default; Client Portal light (`.theme-portal`). Components use semantic tokens only. Inter body, Manrope display, Lucide icons, self-hosted fonts (no runtime font requests). | AMD-FA-004 | Proposed |
| D-39 | **Provisional estimates.** Studio OS may propose estimates from a task''s size and risk; they are flagged provisional, rank slightly lower, and become real when a person saves or confirms them. | AMD-FA-004 Available Time | Proposed |
| D-40 | **Current-release work ranks first in Available Time.** The earliest unreleased release gets a boost; Later work is pushed down. | Keeps recommendations aimed at what ships next | Proposed |
', 'imported', 'approved' from rec;
drop table _ws;
update knowledge_revisions set approved_by = '00000000-0000-4000-8000-000000000001' where approved_by is null and status = 'approved';
