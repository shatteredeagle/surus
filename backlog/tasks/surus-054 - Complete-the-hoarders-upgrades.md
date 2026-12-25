---
id: SURUS-054
title: Complete the hoarder's upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-25T22:27:44Z'
field_updated_at:
  content: '2026-12-25T22:27:44.311Z'
labels:
  - hoarder
  - economy
milestone: m-5
dependencies:
  - SURUS-053
  - SURUS-043
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 54000
workflow_history:
  - at: '2026-12-25T21:10:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The prototype has three upgrades: hearing, echo length and burrow speed. The plan also lists toughness and swarm size. With all five, the player can choose to be quick, sharp-eared, sturdy or many.

**In scope:** the two missing upgrades, and room for more than three on screen and on the controls. **Out of scope:** the glow idea (SURUS-083) and permanent upgrades (SURUS-042).

**Start here:** add `data/hoarder/upgrades/toughness.tres` (new) and `data/hoarder/upgrades/swarm_size.tres` (new), list them in `src/hoarder/hoarder_phase.tscn`, and read them in `src/rules/hoarder_stats.gd`. An effect in `src/rules/upgrade_def.gd` is a multiplier, but toughness counts hits, so use the level owned. The loss when caught is in `src/hoarder/hoarder_phase.gd`.

**Check it by:** more cases in `tests/unit/test_upgrades.gd`, a soak run, and a capture of the list with five upgrades.

**OPEN:** does toughness refill? The card says a hit is survived without losing water. Suggested default: each level absorbs one hit, and one comes back every 60 seconds. **OPEN:** how to buy more than four on a controller. Suggested default: up and down pick a row, right buys.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Toughness and swarm size can be bought during the phase, and each changes play at once
- [ ] #2 With toughness ready, being caught costs no water, and the player sees that it was used
- [ ] #3 Five or more upgrades can be bought with keyboard and with a controller, and all fit on screen
- [ ] #4 The auto-buyer handles the new upgrades with no special case, checked in a test
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
