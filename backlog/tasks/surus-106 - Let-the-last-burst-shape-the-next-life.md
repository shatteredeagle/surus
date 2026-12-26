---
id: SURUS-106
title: Let the last burst shape the next life
status: To Do
assignee: []
created_date: '2026-12-26T14:22:56Z'
labels:
  - leviathan
  - hoarder
  - homemade
milestone: m-5
dependencies:
  - SURUS-038
  - SURUS-105
  - SURUS-052
decisions:
  - decision-7
priority: high
type: feature
ordinal: 52500
workflow_history:
  - at: '2026-12-26T14:22:56Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The end of one life should matter to the start of the next. When the leviathan bursts, it breaks into hoarders, and the player goes on as one of them. Where it burst decides which upgrades that life is more likely to be offered. The owner settled this on December 26, 2026.

**Behaviour:** the desert has a few regions, and each favours one kind of upgrade. The next life starts in the region where the last one ended. Every upgrade can still turn up, but the favoured ones come more often. The place gives choices and never a head start in water or strength.

**In scope:** the regions, the rule from burst place to odds, following one hoarder out of the burst, and showing the link to the player. **Out of scope:** the burst itself (SURUS-038), permanent currency (SURUS-040), final look (SURUS-072).

**Start here:** the burst place is in `src/rules/life_record.gd` (from SURUS-038). Add `src/rules/burst_legacy.gd` (new), which turns a place into odds for `src/rules/upgrade_offer.gd` (SURUS-105), with its numbers in `data/life/regions.tres` (new).

**Check it by:** `tests/unit/test_burst_legacy.gd` (new), and first a quick playable test with two regions before anything is polished.

**Practice:** homemade. No game was found where the place of your last death sets up your next start in this way, so test it early. One warning from Carrion: its makers cut a splitting ability because it weakened the bond with the monster. So the view stays with one hoarder and does not cut away.

**Watch out:** with only five or six hoarder upgrades, the odds may be too subtle to notice. If so, add upgrades before adding regions.

**OPEN:** how many regions. Suggested default: three, favouring hearing, movement and staying safe.
**OPEN:** does what the leviathan ate matter too? Suggested default: no, only the place, so the player can see the cause.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Bursting in two different regions gives clearly different offers over 100 seeds, checked in a test
- [ ] #2 Every upgrade can still be offered in every region
- [ ] #3 Two lives that begin in different regions start with the same water and stats, checked in a test
- [ ] #4 The player can see which region they are in before they burst, and what it favours
- [ ] #5 The first life, with no burst before it, gets even odds
- [ ] #6 A starved burst shapes the next life in the same way as a chosen one
- [ ] #7 After three lives the owner can say what a burst in each region would bring, without being told
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
