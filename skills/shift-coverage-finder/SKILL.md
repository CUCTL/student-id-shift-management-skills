---
name: shift-coverage-finder
description: Use when the user needs replacement coverage for an absence or uncovered shift, and wants ranked candidate students without overlaps or policy conflicts.
---

# Shift Coverage Finder

Use this skill to identify the best available replacement options for an uncovered shift.

## Inputs

- Primary file: `shifts.csv`
- Optional file: `availability.csv`
- Optional file: `shift_rules.yaml`

## Workflow

1. Identify the uncovered shift from the user's request or from schedule gaps.
2. Build a candidate list from students already in the schedule or availability file.
3. Exclude candidates with:
- direct schedule overlaps
- unavailability for the requested window
- rule violations such as hour limits
4. Rank remaining candidates by:
- no conflicts
- lowest added weekly load
- schedule proximity on the same day
- minimal exception handling needed
5. Return the top candidates with short tradeoff notes.

## Output Format

Return:

- `Requested Coverage`
- `Best Options`
- `Excluded Candidates`
- `Notes`

## Guardrails

- Be explicit about why a candidate is excluded.
- Prefer solutions that preserve consistent staffing patterns.
- If availability data is missing, say that ranking is based on current schedule only.
