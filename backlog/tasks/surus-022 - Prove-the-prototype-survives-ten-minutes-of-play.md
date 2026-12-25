---
id: SURUS-022
title: Prove the prototype survives ten minutes of play
status: Done
assignee: []
created_date: '2026-12-25T21:10:27Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:46.035Z'
  content: '2026-12-25T21:32:59.326Z'
labels:
  - tooling
milestone: m-1
dependencies:
  - SURUS-020
  - SURUS-021
  - SURUS-018
  - SURUS-016
references:
  - 'Design doc section: First prototype'
modified_files:
  - tools/soak.gd
  - tools/soak.sh
priority: high
type: task
ordinal: 22000
workflow_history:
  - at: '2026-12-25T21:10:27Z'
    status: To Do
  - at: '2026-12-25T21:27:46Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner's time is the scarcest thing in the project. Crashes, stuck hunters and slowdowns should be found by a machine first.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A scripted player runs the full scene for ten game minutes with no errors
- [x] #2 Over that run it finds water, buys upgrades and gets chased
- [x] #3 Object and memory counts are steady between minute two and minute ten
- [x] #4 The controls shown on screen are enough to start, with no explanation of what an echo is
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
DoD 1: tools/check.sh passes locally; CI has not run yet, see SURUS-005.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
tools/soak.sh plays ten game minutes in seconds, and check.sh now runs it: 75 pockets, 36 upgrades, 84 chases, 20 catches, no errors, steady memory. It says nothing about frame rate on a real screen.
<!-- SECTION:FINAL_SUMMARY:END -->
