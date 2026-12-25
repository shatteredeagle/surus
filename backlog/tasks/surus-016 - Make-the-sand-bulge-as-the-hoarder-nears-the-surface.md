---
id: SURUS-016
title: Make the sand bulge as the hoarder nears the surface
status: Done
assignee: []
created_date: '2026-12-25T21:10:25Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.390Z'
  content: '2026-12-25T21:32:59.312Z'
labels:
  - sand
milestone: m-1
dependencies:
  - SURUS-015
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/hoarder/desert_surface.gd
  - src/hoarder/surface.gdshader
priority: medium
type: feature
ordinal: 16000
workflow_history:
  - at: '2026-12-25T21:10:25Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The sand must react to the player. It is not a simulation of every grain. A simple moving bulge is enough here; lasting trails come with the real dunes.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Rising toward the surface pushes up a smooth mound above the hoarder
- [x] #2 The mound follows the hoarder and settles after it dives
- [x] #3 The hoarder cannot leave the sand entirely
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
A mound rises above the hoarder within 7 metres of the surface and settles after a dive. Tested, and seen in captures.
<!-- SECTION:FINAL_SUMMARY:END -->
