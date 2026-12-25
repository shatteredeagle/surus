---
id: SURUS-020
title: Tune the feel with live sliders
status: Done
assignee: []
created_date: '2026-12-25T21:10:26Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.825Z'
  content: '2026-12-25T21:32:59.324Z'
labels:
  - ui
milestone: m-1
dependencies:
  - SURUS-019
  - SURUS-014
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/ui/tuning_panel.gd
priority: high
type: feature
ordinal: 20000
workflow_history:
  - at: '2026-12-25T21:10:26Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Several open questions can only be settled by playing. The owner needs to change them mid-play and send the result back without knowing where they live in the code.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Sliders change echo fade (one second to never), hearing range, ambient brightness, camera distance and burrow speed while playing
- [x] #2 Upgrades still work on top of the tuned values
- [x] #3 One button copies all current values as text to paste into a card
- [x] #4 The panel shows the frame rate and the build commit
- [x] #5 One button restores the defaults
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
Five live sliders, copy, reset, frame rate and build commit, on Tab. Upgrades multiply the tuned values.
<!-- SECTION:FINAL_SUMMARY:END -->
