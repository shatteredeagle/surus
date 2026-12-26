---
id: SURUS-050
title: Add the mote's own upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:37Z'
updated_date: '2026-12-26T14:23:00Z'
field_updated_at:
  content: '2026-12-26T14:23:00.171Z'
labels:
  - mote
  - economy
milestone: m-4
dependencies:
  - SURUS-048
  - SURUS-019
references:
  - 'Design doc section: Upgrades and prestige'
priority: low
type: feature
ordinal: 50000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

Small, steady upgrades paid in traces, so that even the calm phase has something growing. The proposed first three are absorb radius, drift speed and joining range.

**In scope:** the three upgrades, and a way to buy them that fits the mood. **Out of scope:** permanent upgrades (SURUS-042) and changing the shared pricing rules.

**Start here:** `src/rules/upgrade_def.gd` and `src/rules/upgrade_shop.gd` as they are. Add three files in `data/mote/upgrades/` (new) and `src/rules/mote_stats.gd` (new), modelled on `src/rules/hoarder_stats.gd`. The three existing upgrade buttons in `src/hoarder/player_input.gd` are enough. The list in `src/ui/hud.gd` can be reused once it takes a currency name, which SURUS-037 adds.

**Check it by:** `tests/unit/test_mote_stats.gd` (new), and a capture with the upgrade list showing.

**OPEN:** how to offer upgrades without breaking the calm. Suggested default: a small list that fades in when something becomes affordable and fades out again. **OPEN:** does drift speed also strengthen steering? Suggested default: yes, by the same share, so that faster never means less control.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All three can be bought during the phase by keyboard and controller, and each changes play at once
- [ ] #2 They reuse the shared upgrade rules, with new data files and no second pricing system
- [ ] #3 Buying never pauses the drift or covers the screen with a menu
- [ ] #4 At the highest level reached in ten minutes, drift speed can still be steered safely
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
