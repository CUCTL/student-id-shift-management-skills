---
name: manager-weekly-brief
description: Use when the user wants a concise weekly management brief covering scheduled hours, exceptions, coverage concerns, and action items from the student shift schedule.
---

# Manager Weekly Brief

Use this skill to produce a compact operations summary for the next week or another requested date range.

## Inputs

- Primary file: `shifts.csv`
- Optional file: `shift_rules.yaml`

## Workflow

1. Determine the requested reporting window. Default to the next 7 days if none is given.
2. Expand recurring shifts into the reporting window.
3. Separate routine shifts from one-off exceptions.
4. Summarize total hours by student during the window.
5. Flag coverage gaps, unusual load patterns, expiring schedules, and policy concerns.
6. End with the fewest action items needed by management.

## Output Format

Return:

- `Coverage Snapshot`
- `Hours By Student`
- `Exceptions`
- `Risks`
- `Action Items`

## Guardrails

- Keep the brief concise and readable in one pass.
- Focus on manager decisions, not raw row dumps.
- If there are no major issues, say so explicitly.
