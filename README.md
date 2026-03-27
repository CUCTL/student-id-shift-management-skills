# Student ID Shift Management Skills

Codex skills for managing student worker schedules stored in CSV files.

This repository includes five skills:

- `shift-audit`
- `shift-change-processor`
- `shift-coverage-finder`
- `manager-weekly-brief`
- `shift-policy-checker`

These skills are designed for recurring shift schedules with one-off exceptions and manager-facing summaries.

## Repository Layout

- `skills/` contains the installable Codex skills
- `examples/` contains sample CSV and policy files
- `install.sh` links or copies the skills into `~/.codex/skills`

## Expected Shift CSV

The default schedule format uses these columns:

- `student_name`
- `email`
- `canvas_user_id`
- `day_of_week`
- `shift_start`
- `shift_end`
- `start_date`
- `end_date`
- `timezone`

## Local Install

Symlink the skills into your Codex home:

```bash
./install.sh
```

Copy the skills instead of symlinking:

```bash
./install.sh --copy
```

Overwrite existing installed skill folders if needed:

```bash
./install.sh --force
```

## Suggested Workflow

1. Run `shift-audit` before publishing or changing a schedule.
2. Use `shift-change-processor` for manager-requested edits.
3. Use `shift-policy-checker` when you need formal rules enforced.
4. Use `shift-coverage-finder` for absences or uncovered shifts.
5. Use `manager-weekly-brief` for the weekly staffing summary.

## Public Repo Safety

Do not commit real student schedules, real emails, or payroll-sensitive exports to this repository.
Use sanitized samples only.
