---
id: SURUS-067
title: Leave a finished planet for a new one
status: To Do
assignee: []
created_date: '2026-12-25T21:10:43Z'
updated_date: '2026-12-25T22:27:46Z'
field_updated_at:
  content: '2026-12-25T22:27:46.275Z'
labels:
  - planets
  - economy
milestone: m-6
dependencies:
  - SURUS-066
references:
  - 'Design doc section: Planets'
priority: medium
type: feature
ordinal: 67000
workflow_history:
  - at: '2026-12-25T21:10:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Proposed: carrying hoarders to a new, wetter world starts the cycle again. This is the second big reset, so what is lost and what is kept must be clear before the player agrees.

**In scope:** the offer to leave, a clear summary, the reset itself, buying planet-tier upgrades, and choosing the next planet. **Out of scope:** the second planet's content (SURUS-068). Use a copy of the first planet with changed levels until then.

**Start here:** the reset table in `data/economy/resets.tres` (from SURUS-041) already has a "new planet" event. Read the decision from SURUS-065 for the currency and upgrades. Put upgrade files in `data/planet_tier/` (new), and the screen in `src/ui/leave_planet.gd` (new). The finish condition comes from `src/rules/terraforming.gd` (from SURUS-066). Raise the save version in `src/rules/save_codec.gd` (from SURUS-045).

**Check it by:** more cases in `tests/unit/test_progress.gd` (from SURUS-041) that leave a planet and compare what stayed, a stored save from before this card, and captures of the summary.

**OPEN:** must the player leave a finished planet? Suggested default: no, they can stay as long as they like. **OPEN:** can they return? Suggested default: not yet, ask the owner.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Leaving is offered only when the planet is finished, and is never forced
- [ ] #2 Before confirming, the player sees what resets and what stays, taken from the reset table and not written by hand
- [ ] #3 Planet-tier upgrades can be bought and change the next planet
- [ ] #4 Leaving cannot be triggered twice, and closing the game during it leaves a valid save
- [ ] #5 Saves from before this card still load
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
