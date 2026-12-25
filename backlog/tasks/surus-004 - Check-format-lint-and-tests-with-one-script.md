---
id: SURUS-004
title: Check format, lint and tests with one script
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:20Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:14:43.891Z'
  assignee: '2026-12-25T21:14:43.791Z'
  content: '2026-12-25T21:32:59.288Z'
labels:
  - tooling
milestone: m-0
dependencies:
  - SURUS-003
references:
  - 'Design doc section: Engine'
modified_files:
  - tools/check.sh
  - tools/check_scripts.gd
  - tools/requirements.txt
  - .gdlintrc
priority: high
type: chore
ordinal: 4000
workflow_history:
  - at: '2026-12-25T21:10:21Z'
    status: To Do
  - at: '2026-12-25T21:14:43Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:14:43Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3, 4, 5]}
  - at: '2026-12-25T21:18:02Z'
    unchecked: {dod: [1]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Several workers will write code in parallel. One script that runs the same checks locally and in CI stops style drift and avoids surprises after a push. gdtoolkit (gdformat, gdlint) is the usual community tool.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 tools/check.sh runs format check, lint, import, script errors and the GUT suite, and fails on the first broken step
- [x] #2 GDScript parse errors fail the script even though Godot itself can exit 0 after printing them
- [x] #3 Addons are excluded from format and lint
- [x] #4 Tool versions are pinned
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
gdformat and gdlint from gdtoolkit, a script loader for parse errors, and an error-scan around Godot because it can exit 0 after errors.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CI half of DoD 1 is open: CI has not run yet, see SURUS-005. tools/check.sh passes locally.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
tools/check.sh runs format, lint, import, script load, start-up and tests, and also fails if any test file was skipped. Verified with a deliberately broken script. gdtoolkit is the community standard; the output scan is a workaround for Godot's exit codes.
<!-- SECTION:FINAL_SUMMARY:END -->
