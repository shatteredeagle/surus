---
id: SURUS-019
title: Buy three upgrades priced from a data file
status: Done
assignee: []
created_date: '2026-12-25T21:10:26Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.714Z'
  content: '2026-12-25T21:32:59.321Z'
labels:
  - economy
  - rules
milestone: m-1
dependencies:
  - SURUS-017
references:
  - 'Design doc section: Upgrades and prestige'
modified_files:
  - src/rules/upgrade_def.gd
  - src/rules/upgrade_shop.gd
  - src/rules/hoarder_stats.gd
  - data/hoarder/upgrades
priority: high
type: feature
ordinal: 19000
workflow_history:
  - at: '2026-12-25T21:10:26Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The prototype needs the feeling of the sense growing: hear farther, echoes last longer, burrow faster. Cost follows the standard idle-game formula, base x growth ^ owned, with growth between 1.07 and 1.15.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 All three upgrades can be bought with water during play, and each changes play at once
- [x] #2 Changing a price or effect needs only a data file edit
- [x] #3 An upgrade that cannot be afforded says so and takes nothing
- [x] #4 Cost and effect rules are tested without a scene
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
Three upgrades from data files using the established cost curve base x growth ^ owned, with growth 1.12 to 1.15.
<!-- SECTION:FINAL_SUMMARY:END -->
