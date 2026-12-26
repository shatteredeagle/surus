---
id: SURUS-105
title: Choose upgrades on a screen between hoarder runs
status: Done
assignee:
  - '@claude'
created_date: '2026-12-26T14:22:55Z'
updated_date: '2026-12-26T14:44:20Z'
field_updated_at:
  status: '2026-12-26T14:44:20.797Z'
  assignee: '2026-12-26T14:44:20.680Z'
  content: '2026-12-26T14:44:20.797Z'
labels:
  - hoarder
  - ui
  - economy
milestone: m-1
dependencies:
  - SURUS-104
decisions:
  - decision-7
priority: high
type: feature
ordinal: 24200
workflow_history:
  - at: '2026-12-26T14:22:56Z'
    status: To Do
  - at: '2026-12-26T14:44:20Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T14:44:20Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6, 7, 8], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Between two runs the player spends banked water. The screen offers a few upgrades and not all of them, so each life goes a little differently. The owner settled this on December 25 and 26, 2026.

**Behaviour:** the screen shows the water banked and three upgrades, picked at random from all hoarder upgrades. The player may ask for a new three once per visit. Upgrades last the whole life. From here the player starts the next run.

**This replaces:** buying during a hoarder run with keys 1 to 3, the D-pad and the buttons on phones. The leviathan still buys during play, because it has only one run.

**In scope:** the offer rule, the screen, and removing the old way to buy. **Out of scope:** how the last burst changes the odds (the last new card), permanent upgrades (SURUS-042) and the merge button (SURUS-055).

**Start here:** `src/rules/upgrade_offer.gd` (new) picks the three from a list and a seed. `src/ui/between_runs.gd` (new) is the screen. Prices stay in `src/rules/upgrade_shop.gd`. The bots in `tools/bots` buy at once during play, so they need to buy here instead.

**Check it by:** `tests/unit/test_upgrade_offer.gd` (new), an integration test of two runs with a purchase between them, captures, and `tools/bots.sh`.

**Practice:** three random offers are common in games built on short runs. The known criticism is that the choice can be obvious or arbitrary: https://keithburgun.net/pick-1-of-3-is-a-missed-game-design-opportunity/

**Watch out:** only three hoarder upgrades exist today, so the offer cannot surprise anyone until SURUS-054 and SURUS-083 add more.

**OPEN:** how many of the three can be bought in one visit. Suggested default: each of them once, if there is enough water. Water left over stays banked.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 After a run the screen shows three different upgrades, chosen by a rule that can be given odds for each one
- [x] #2 One new three can be asked for on each visit, and not a second
- [x] #3 When any upgrade is affordable, at least one offered upgrade is affordable, checked in a test
- [x] #4 A purchase changes the very next run and lasts until the end of the life
- [x] #5 The player can always start the next run without buying
- [x] #6 The screen works with mouse, keyboard, controller and touch
- [x] #7 Upgrades can no longer be bought during a hoarder run
- [x] #8 The bots are run again, and the notes compare what the reckless and the careful bot can buy, so the owner can say if being loud still pays too well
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
The button for three others is hidden while only three upgrades exist, because it could show nothing new. A test with six upgrades uses it. The screen ignores presses for 0.7 seconds, so a thumb on ping cannot buy by accident.
Is being loud still too good? Test players with all hazards, 10 seeds of 10 minutes, water found, brought home, upgrades: careful 103, 75, 6.2. Middling 206, 144, 10.9. Reckless 515, 129, 8.2. Before, the reckless one bought about three times as many upgrades as the careful one.
Keyboard, controller, mouse and touch are tested with real input events. Touch was also tried in the browser build in Chromium at iPhone size, not on a real phone.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Upgrades are bought on a screen between runs, and no longer during one.
<!-- SECTION:FINAL_SUMMARY:END -->
