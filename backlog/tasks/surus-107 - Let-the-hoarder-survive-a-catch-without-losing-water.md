---
id: SURUS-107
title: Let the hoarder survive a catch without losing water
status: Done
assignee:
  - '@claude'
created_date: '2026-12-26T14:50:20Z'
updated_date: '2026-12-26T15:01:00Z'
field_updated_at:
  status: '2026-12-26T15:01:00.165Z'
  content: '2026-12-26T15:01:00.165Z'
labels:
  - hoarder
  - economy
milestone: m-1
dependencies:
  - SURUS-105
priority: high
type: feature
ordinal: 24300
workflow_history:
  - at: '2026-12-26T14:50:21Z'
    status: In Progress
  - at: '2026-12-26T15:01:00Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Split from SURUS-054, because swarm size has to wait for the followers (SURUS-053) and toughness does not. With the glow (SURUS-083) it makes five upgrades, so the three on offer start to differ.

**Behaviour:** each level absorbs one catch per run without losing water. All of them come back at the start of the next run.

**In scope:** the upgrade, its use when caught, and showing what is left. **Out of scope:** swarm size (SURUS-054).

**Start here:** `data/hoarder/upgrades/tougher.tres` (new), `src/rules/run_clock.gd` and `src/rules/hoarder_stats.gd`.

**Check it by:** unit and integration tests, captures, and `tools/bots.sh`, because it may make being loud pay again.

**OPEN:** is one catch per level the right strength? Suggested default: yes, until the owner has played it.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Each level absorbs one catch in a run, and all come back on the next run, checked in a test
- [x] #2 A catch that is absorbed costs no water, and the player sees that it was used and how many are left, on a computer and on a phone
- [x] #3 The three on offer differ from visit to visit
- [x] #4 The bots are run again, and the notes say whether being loud pays more
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Test players with all hazards, 10 seeds of 10 minutes, upgrades bought before and after the glow and toughness: careful 6.2 and 6.1, middling 10.9 and 10.9, reckless 8.2 and 7.9. Being loud does not pay more. With five upgrades, down on a controller could reach the wrong button; the way between buttons is now set by hand and tested.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Each level keeps your water through one catch per run.
<!-- SECTION:FINAL_SUMMARY:END -->
