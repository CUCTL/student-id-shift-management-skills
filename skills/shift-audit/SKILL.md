---
name: shift-audit
description: Use when the user wants to validate a student worker shift CSV, detect overlaps or duplicates, summarize hours, or review schedule exceptions before publishing or payroll.
---

# Shift Audit

Use this skill for manager-facing validation of a shift CSV such as `shifts.csv`.

## Inputs

- Primary file: `shifts.csv`
- Optional comparison file: `availability.csv`
- Optional policy file: `shift_rules.yaml`

Expected columns:

- `student_name`
- `email`
- `canvas_user_id`
- `day_of_week`
- `shift_start`
- `shift_end`
- `start_date`
- `end_date`
- `timezone`

## Workflow

1. Load the CSV and confirm every row has the expected columns.
2. Validate date, time, timezone, and day-of-week values.
3. Detect duplicate rows.
4. Detect overlaps for the same student on the same day.
5. Highlight one-off shifts where `start_date == end_date`.
6. Summarize scheduled hours by student.
7. If a rules file is present, note violations but do not modify data.

## Output Format

Return a concise report with these sections in this order:

- `Errors`
- `Warnings`
- `Informational Notes`
- `Hours By Student`

## Guardrails

- Do not rewrite the CSV unless the user explicitly asks for a fix.
- Keep findings concrete and reference the affected rows when possible.
- Distinguish clearly between structural errors and manager-approved exceptions.
