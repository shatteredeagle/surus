---
id: SURUS-091
title: Decide how a run ends and what follows
status: Done
assignee:
  - '@owner'
created_date: '2026-12-25T22:42:39Z'
updated_date: '2026-12-26T14:23:23Z'
field_updated_at:
  content: '2026-12-26T14:23:23.526Z'
  status: '2026-12-26T14:23:23.526Z'
labels:
  - decision
milestone: m-5
dependencies: []
priority: high
type: task
ordinal: 24950
workflow_history:
  - at: '2026-12-25T22:42:39Z'
    status: To Do
  - at: '2026-12-26T14:23:00Z'
    checked: {ac: [1, 2, 3, 4]}
  - at: '2026-12-26T14:23:23Z'
    from: To Do
    status: Done
    checked: {dod: [4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This decision sets the whole structure of the game. The owner settled it on December 25 and 26, 2026. The answers are below and in the new project decision "Split a life into short hoarder runs and one long leviathan run".

**The model the owner has in mind:** incremental games that run on a timer or on energy. You gather as much as you can, go to a screen, maybe buy upgrades, and start another run. It is not settled that there should be a real fail state at all.

**Settled:** when the hoarder's energy runs out, the player goes to an upgrade screen and then on another short run. The leviathan is unlocked by the total water gathered in this life, and the player chooses when.
**Settled:** there is no fail state. Being caught costs half of the water found on this run, and never ends the run.
**Settled:** energy is its own meter, separate from water. If water were both, the player would always reach the upgrade screen with nothing to spend.

**Words to use from now on:** a *run* is one hoarder outing. A *life* is everything up to the burst: several hoarder runs, then one leviathan run. The mote phase is parked.

**In scope:** the decision, and updates to the cards it changes. **Out of scope:** building any of it.

**Start here:** SURUS-040, SURUS-041, SURUS-042, SURUS-052, SURUS-055 and SURUS-058. The hoarder's water is in `src/rules/upgrade_shop.gd`, and what a catch costs is in `src/hoarder/hoarder_phase.gd`.

**Practice:** short runs with an upgrade screen between them are a common shape for incremental games. A worker should bring the owner two or three named examples with sources before the decision.

**Depends on:** nothing. It can be decided at any time, and the play test (SURUS-023) may help.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The owner has said what happens when the hoarder's energy runs out
- [x] #2 The owner has said whether the game has a real fail state
- [x] #3 The owner has said what the hoarder's energy is, or that there is none
- [x] #4 The answers are recorded as a decision with backlog decision, and every card that depends on this one is updated to match
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Examples for the decision, from web search summaries only. The pages themselves could not be opened from the build machine, so check before relying on details.

1. Nodebuster: short runs. Health drains faster the longer you stay. A run ends at zero health, at the boss, or when you quit. Then a skill tree. Beating the boss raises a prestige level. About 4 hours in all. https://higherplaingames.com/pc/nodebuster-review/ and https://www.incrementaldb.com/community/review/5808
2. Hungry Shark Evolution: a big creature that must keep eating, because health doubles as hunger. Coins buy upgrades. Bigger sharks are unlocked over many runs. https://www.levelwinner.com/hungry-shark-evolution-guide-2021-update-tips-tricks-strategies/
3. Kaiju Evolution Survivor: four size stages from microscopic to giant, about 20 minutes a run, permanent upgrades between runs. It looks like growth happens inside one run, but no source says so outright. https://store.steampowered.com/app/3412230/Kaiju_Evolution_Survivor/

Suggestion, not decided: small runs like 1 for the hoarder, inside a bigger life that ends as the leviathan. Water drains as energy. Running out leads to the upgrade screen. The merge into the leviathan is earned over several runs.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
The owner settled the run structure. It is recorded in decision-007, and the cards that depend on it are updated. New cards: SURUS-104, SURUS-105 and SURUS-106. The mote cards SURUS-046 to SURUS-051 are parked. No game code changed, so the parts of the definition of done about code and captures do not apply.
<!-- SECTION:FINAL_SUMMARY:END -->
