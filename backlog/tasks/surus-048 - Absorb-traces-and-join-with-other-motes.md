---
id: SURUS-048
title: Absorb traces and join with other motes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-26T14:22:59Z'
field_updated_at:
  content: '2026-12-26T14:22:59.965Z'
labels:
  - mote
milestone: m-4
dependencies:
  - SURUS-047
references:
  - 'Design doc section: The three phases'
priority: low
type: feature
ordinal: 48000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

Decided: the player searches for traces to take in and for other motes to team up with. Proposed: the phase ends when enough have joined to form a hoarder. Joining is therefore both the reward and the goal.

**In scope:** traces as currency, other motes that join, visible progress and the end of the phase. **Out of scope:** spending traces (SURUS-050), losing motes (SURUS-049), what follows the phase (SURUS-052).

**Start here:** `src/rules/joining.gd` (new) counts joined motes and reports the end. Drifting things go in `src/mote/drifters.gd` (new). Traces are earned through an `UpgradeShop` from `src/rules/upgrade_shop.gd`, the same as water. Numbers go in `data/mote/tuning.tres` (from SURUS-046).

**Check it by:** `tests/unit/test_joining.gd` (new), a scripted drift that reaches the end, and captures at the start, half way and just before the end.

**OPEN:** how many must join. Suggested default: 24, reached in 3 to 5 minutes by a relaxed player. **OPEN:** how progress shows without numbers. Suggested default: joined motes gather round you and slowly take on the outline of a hoarder.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Touching a trace absorbs it and adds currency
- [ ] #2 Other motes join on contact and visibly stay with you
- [ ] #3 A person shown captures of the start, half way and near the end can put them in order without any number on screen
- [ ] #4 The phase reports its end exactly once when enough have joined, with the amount in a data file
- [ ] #5 New traces and motes keep drifting in, so the phase can always be finished
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
