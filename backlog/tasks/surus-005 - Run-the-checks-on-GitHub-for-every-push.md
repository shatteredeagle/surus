---
id: SURUS-005
title: Run the checks on GitHub for every push
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:21Z'
updated_date: '2026-12-25T22:18:27Z'
field_updated_at:
  status: '2026-12-25T21:14:44.814Z'
  assignee: '2026-12-25T21:14:44.815Z'
  content: '2026-12-25T22:18:27.352Z'
labels:
  - tooling
milestone: m-0
dependencies:
  - SURUS-004
references:
  - 'Design doc section: Engine'
modified_files:
  - .github/workflows/ci.yml
  - tools/install_godot.sh
priority: high
type: chore
ordinal: 5000
workflow_history:
  - at: '2026-12-25T21:10:21Z'
    status: To Do
  - at: '2026-12-25T21:14:44Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Workers push from machines that differ. CI is the shared answer to whether the branch is healthy.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A push to any branch runs tools/check.sh on GitHub
- [ ] #2 The Godot download is checksum verified and cached between runs
- [ ] #3 Test results are kept as an artifact when the run fails
- [ ] #4 A newer push to the same branch cancels the older run
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
One Linux job that runs tools/check.sh with a cached, checksum-verified Godot.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
CI is on hold and nothing has run on GitHub yet. Checks and Mac builds run locally with tools/check.sh and tools/export_mac.sh.

Rehearsed every CI step in a clean clone with an empty home folder: install, checks and export all pass. Criteria stay open until GitHub runs it.

CI now runs on every push. The two notes above about a hold are out of date.
<!-- SECTION:NOTES:END -->
