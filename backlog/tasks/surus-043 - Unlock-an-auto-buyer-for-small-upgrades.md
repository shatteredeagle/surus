---
id: SURUS-043
title: Unlock an auto-buyer for small upgrades
status: To Do
assignee: []
created_date: '2026-12-25T21:10:34Z'
updated_date: '2026-12-26T14:22:57Z'
field_updated_at:
  content: '2026-12-26T14:22:57.425Z'
labels:
  - economy
milestone: m-3
dependencies:
  - SURUS-042
references:
  - 'Design doc section: Upgrades and prestige'
priority: medium
type: feature
ordinal: 43000
workflow_history:
  - at: '2026-12-25T21:10:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Later lives repeat the same small purchases. The auto-buyer is the owner's decided example of automation: once unlocked, it keeps buying whatever costs least, and the player can stay in the sand. Between hoarder runs it buys the cheapest of the upgrades on offer, and the player may skip the screen. In the leviathan phase it buys during play.

**In scope:** the choice rule, the unlock, the switches and a small sign that something was bought. **Out of scope:** new upgrades (SURUS-054) and other kinds of automation.

**Start here:** add `src/rules/auto_buyer.gd` (new), which looks at an `UpgradeShop` from `src/rules/upgrade_shop.gd` and picks one upgrade. The unlock is a permanent upgrade in `data/permanent/` (from SURUS-042). Call it from the screen between hoarder runs, and from the leviathan scene at a steady pace. An auto-buyer as a reward for a reset is an established pattern.

**Check it by:** `tests/unit/test_auto_buyer.gd` (new) for the rule, and an integration test that levels rise between two hoarder runs without a key press.

**OPEN:** what breaks a tie. Suggested default: the lowest level first, then list order. **OPEN:** how fast it buys. Suggested default: at most one purchase per second, so the player notices each one.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Before it is unlocked nothing is bought automatically, and once unlocked it buys the cheapest affordable upgrade
- [ ] #2 It can be switched off as a whole and for each upgrade, and stays that way in the next life
- [ ] #3 It never spends permanent currency, checked in a test
- [ ] #4 The choice rule is tested, including ties, nothing affordable and everything switched off
- [ ] #5 It works in the hoarder and leviathan phases without code for each upgrade
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
