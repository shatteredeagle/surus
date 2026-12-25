---
id: SURUS-037
title: Add the leviathan's own upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T22:27:41Z'
field_updated_at:
  content: '2026-12-25T22:27:41.727Z'
labels:
  - leviathan
  - economy
milestone: m-2
dependencies:
  - SURUS-028
  - SURUS-019
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 37000
workflow_history:
  - at: '2026-12-25T21:10:33Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Every phase has small, steady upgrades bought with its own currency. Here the currency is biomass, earned by eating. The proposed first four are mouth width, calorie efficiency, turn rate and starting reserve.

**In scope:** biomass, the four upgrades and buying them during play. **Out of scope:** permanent upgrades (SURUS-042), the auto-buyer (SURUS-043), growth from eating (SURUS-029). Bought mouth width multiplies the grown width.

**Start here:** `src/rules/upgrade_def.gd` and `src/rules/upgrade_shop.gd` do the pricing and need no change. Put four files in `data/leviathan/upgrades/` (new), and apply them in `src/rules/leviathan_stats.gd` (new), as `src/rules/hoarder_stats.gd` does. Efficiency lowers hunger, so divide by its effect.

**Watch out:** `src/hoarder/player_input.gd` and `project.godot` have only three upgrade buttons, and `src/ui/hud.gd` says "water" in its text. Add a fourth action (key 4, D-pad down) and let the currency name be passed in.

**Check it by:** `tests/unit/test_leviathan_stats.gd` (new), and a capture of the upgrade list.

**OPEN:** starting reserve does nothing for a life that has already begun. Suggested default: buying it also adds that much energy at once, so it is felt during this life.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Eating earns biomass, at a rate set in data
- [ ] #2 All four upgrades can be bought during the phase by keyboard and controller, and each changes play at once
- [ ] #3 They reuse the prototype's upgrade rules without a second pricing system
- [ ] #4 An upgrade that cannot be afforded says so and takes nothing
- [ ] #5 The screen names biomass and not water
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
