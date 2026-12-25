---
id: SURUS-014
title: Add a listen-only switch
status: Done
assignee: []
created_date: '2026-12-25T21:10:24Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.050Z'
  content: '2026-12-25T21:32:59.309Z'
labels:
  - sound-sense
milestone: m-1
dependencies:
  - SURUS-013
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/sound/echo_field.gd
  - src/ui/hud.gd
priority: high
type: feature
ordinal: 14000
workflow_history:
  - at: '2026-12-25T21:10:24Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The leviathan never pings and sees only what makes noise. Trying that sense early, inside the prototype, is the cheapest test of the riskiest later idea.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 One key switches between pinging and listening while playing
- [x] #2 While listening, pings are off and only things that make noise draw themselves
- [x] #3 A silent object stays dark while listening
- [x] #4 The screen always shows which mode is on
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
L switches senses. Listening clears old pings, blocks new ones and lights only things whose noise is heard. Very faint ambient light still shows shapes within a few metres; the ambient slider at zero removes it.
<!-- SECTION:FINAL_SUMMARY:END -->
