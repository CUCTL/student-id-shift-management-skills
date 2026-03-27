---
name: shift-change-processor
description: Use when the user wants to add, remove, update, or swap student shifts in a CSV using plain-language manager requests, with automatic revalidation after the change.
---

# Shift Change Processor

Use this skill when a manager describes a schedule change in natural language.

## Inputs

- Primary file: `shifts.csv`
- Optional policy file: `shift_rules.yaml`

## Workflow

1. Parse the manager request into a concrete operation:
- add shift
- cancel shift
- shorten or extend shift
- swap coverage
- create one-day exception
2. Find the smallest set of affected rows in the CSV.
3. Preserve existing data that is not part of the request.
4. Apply the edit carefully.
5. Re-run the `shift-audit` workflow against the updated file.
6. Report both the change and any remaining issues.

## Output Format

Return:

- `Requested Change`
- `Rows Added, Updated, or Removed`
- `Post-Change Audit Notes`

## Guardrails

- Never make broad rewrites when one targeted edit will do.
- If the request is ambiguous, state the assumption you are making before editing.
- Preserve one-off exception rows unless the request explicitly removes them.
