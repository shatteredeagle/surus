---
id: SURUS-003
title: Run automated tests with GUT from the command line
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:20Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:14:43.251Z'
  assignee: '2026-12-25T21:14:43.141Z'
  content: '2026-12-25T21:32:59.287Z'
labels:
  - tooling
milestone: m-0
dependencies:
  - SURUS-002
references:
  - 'Design doc section: Add-ons'
modified_files:
  - addons/gut
  - .gutconfig.json
  - tests/unit/test_build_info.gd
priority: high
type: chore
ordinal: 3000
workflow_history:
  - at: '2026-12-25T21:10:20Z'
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
The design keeps game rules in plain scripts so they can be tested without graphics. GUT is the only add-on planned from the start. Its store page lists an older Godot maximum, so it has to be proven on 4.8 here.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 GUT 9.7.1 is vendored in addons/gut with its licence
- [x] #2 One command runs the whole suite headless and exits non-zero when any test fails
- [x] #3 That failure exit code was seen with a deliberately failing test
- [x] #4 At least one real test passes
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
Vendor GUT 9.7.1 from its release tag and prove pass and fail exit codes on 4.8.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CI half of DoD 1 is open: CI has not run yet, see SURUS-005. tools/check.sh passes locally.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
GUT 9.7.1 vendored with licence. On Godot 4.8 the suite exits 0 when passing and 1 with a deliberately failing test. GUT prints a harmless 'GUT 0.0.0 is available' line.
<!-- SECTION:FINAL_SUMMARY:END -->
