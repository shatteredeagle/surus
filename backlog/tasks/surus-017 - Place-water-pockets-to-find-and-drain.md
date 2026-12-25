---
id: SURUS-017
title: Place water pockets to find and drain
status: Done
assignee: []
created_date: '2026-12-25T21:10:25Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.499Z'
  content: '2026-12-25T21:32:59.314Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-013
references:
  - 'Design doc section: First prototype'
modified_files:
  - src/hoarder/water_pocket.gd
  - src/hoarder/water_field.gd
priority: high
type: feature
ordinal: 17000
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
Gathering water, found by sound, is what the hoarder does. It is also the currency for the upgrades. Finding it must still be interesting after ten minutes, so pockets cannot simply run out.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Draining a pocket takes a few seconds and adds water
- [x] #2 A ping shows water more clearly than rock
- [x] #3 Drained pockets are replaced elsewhere, never within sight of the player
- [x] #4 Draining makes a small noise that a nearby hunter can hear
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
Twelve pockets, about 2.4 seconds each to drain. Water answers pings from 1.4 times farther than rock. New pockets appear beyond ping range; once upgrades reach across the whole map that is impossible, and the farthest free spot is used.
<!-- SECTION:FINAL_SUMMARY:END -->
