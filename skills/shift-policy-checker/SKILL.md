---
name: shift-policy-checker
description: Use when the user wants to enforce scheduling rules such as maximum daily or weekly hours, required coverage windows, allowed work days, or duplicate and overlap restrictions.
---

# Shift Policy Checker

Use this skill when the schedule must be checked against formal staffing rules.

## Inputs

- Primary file: `shifts.csv`
- Required for custom rules: `shift_rules.yaml`

## Typical Rules

- maximum daily hours
- maximum weekly hours
- required coverage windows
- allowed or disallowed work days
- overlap prohibition
- duplicate row prohibition

## Workflow

1. Load the shift CSV.
2. Load policy rules from `shift_rules.yaml` if provided.
3. Validate each row against row-level rules.
4. Validate aggregate limits such as daily and weekly hours.
5. Validate schedule-wide coverage requirements.
6. Return violations with suggested fixes.

## Output Format

Return:

- `Policy Summary`
- `Violations`
- `Warnings`
- `Suggested Fixes`

## Guardrails

- Separate hard violations from softer staffing concerns.
- If no rules file is present, state which default assumptions were used.
- Do not edit the schedule unless the user explicitly asks for a correction.
