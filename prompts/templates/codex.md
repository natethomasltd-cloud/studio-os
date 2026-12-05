# Assignment {{assignment_ref}} — {{task_ref}}: {{task_title}}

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
