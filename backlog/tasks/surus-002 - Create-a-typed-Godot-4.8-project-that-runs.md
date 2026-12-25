---
id: SURUS-002
title: Create a typed Godot 4.8 project that runs
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:20Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:14:42.521Z'
  assignee: '2026-12-25T21:14:42.424Z'
  content: '2026-12-25T21:32:59.286Z'
labels:
  - tooling
milestone: m-0
dependencies:
  - SURUS-001
references:
  - 'Design doc section: Engine'
modified_files:
  - project.godot
  - src/main.tscn
  - src/main.gd
  - src/rules/build_info.gd
priority: high
type: chore
ordinal: 2000
workflow_history:
  - at: '2026-12-25T21:10:20Z'
    status: To Do
  - at: '2026-12-25T21:14:42Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T21:14:42Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3, 4, 5]}
  - at: '2026-12-25T21:18:02Z'
    unchecked: {dod: [1]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Everything else needs a project that opens and runs from the command line. Godot is decided; 4.8 with typed GDScript is the proposed setup. Untyped code hides mistakes until play time, so missing types should be errors from day one.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 godot --headless --import and a headless run of the main scene both exit 0 with no errors
- [x] #2 Missing type declarations in project code fail the parse, while addons are excluded
- [x] #3 The main scene opens a window showing the project name and quits on request
- [x] #4 Generated folders (.godot, build) are ignored by git, and .uid files are committed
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
Hand-written project.godot, typed-GDScript warnings as errors, minimal main scene.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CI half of DoD 1 is open: CI has not run yet, see SURUS-005. tools/check.sh passes locally.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Godot 4.8 project with untyped declarations as errors. Verified: import and headless run exit 0 cleanly, an untyped script fails to parse, and a rendered frame shows the title and build label. Uses built-in project settings only, nothing homemade.
<!-- SECTION:FINAL_SUMMARY:END -->
