# Assignment {{assignment_ref}} — {{task_ref}}: {{task_title}}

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
- Don't mark anything done. Report what you built, the commands you ran and their real output. A person verifies.

## Report back with

1. Summary of what changed and why.
2. Branch, commits and pull request link.
3. Test commands run and their output (paste it; don't summarize a failure as a pass).
4. Screenshots or preview links for anything visual.
5. Anything left undone, and why.
