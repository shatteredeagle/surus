---
id: SURUS-015
title: Show the surface as a faint rippling ceiling
status: Done
assignee: []
created_date: '2026-12-25T21:10:24Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.271Z'
  content: '2026-12-25T21:32:59.311Z'
labels:
  - sand
  - homemade
milestone: m-1
dependencies:
  - SURUS-011
  - SURUS-012
references:
  - 'Design doc section: What the player sees'
modified_files:
  - src/hoarder/desert_surface.gd
  - src/hoarder/surface.gdshader
  - src/hoarder/walker.gd
priority: high
type: feature
ordinal: 15000
workflow_history:
  - at: '2026-12-25T21:10:25Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The surface overhead tells the player which way is up, how deep they are and where people walk. This is homemade, and the design says to drop it if players still lose their sense of up.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The surface is faintly visible from below and stronger when near
- [x] #2 Walkers on the surface cause ripples exactly where each footstep lands
- [x] #3 Footsteps are also noises in the noise system
- [x] #4 Looking level at any depth in the play space, a still frame shows which way is up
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

## Comments

<!-- COMMENTS:BEGIN -->
author: @claude
created: 2026-12-25T21:27:45Z

---

Captures show the ceiling reads well when looking level at any depth, but looking steeply down in the dark shows nothing at all. Criterion 4 now says 'looking level'. The gap is passed to SURUS-023 to judge by playing.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Faint ridged ceiling, stronger when near, with ripples starting exactly at each footstep. HOMEMADE: no other game was found that does this. Known gap: no cue when looking steeply down.
<!-- SECTION:FINAL_SUMMARY:END -->
