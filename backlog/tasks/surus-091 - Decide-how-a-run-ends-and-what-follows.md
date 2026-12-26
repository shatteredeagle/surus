---
id: SURUS-091
title: Decide how a run ends and what follows
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T22:42:39Z'
updated_date: '2026-12-26T13:50:31Z'
field_updated_at:
  content: '2026-12-26T13:50:31.051Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
This decision sets the whole structure of the game, and it is not settled. It belongs to the owner. Several later cards depend on it.

**The model the owner has in mind:** incremental games that run on a timer or on energy. You gather as much as you can, go to a screen, maybe buy upgrades, and start another run. It is not settled that there should be a real fail state at all.

**OPEN, the main question:** when the hoarder's energy runs out, does the player go to the upgrade screen, or on to the leviathan?
**OPEN:** is there a real fail state anywhere, or does every run pay something?
**OPEN:** what is the hoarder's energy? Suggestion, not decided: its water drains slowly as energy, and hunters and nets cost water.

**What the present plan assumes:** one run is a whole life, from mote to leviathan. The hoarder phase has no time limit, and only the leviathan starves (SURUS-026, SURUS-038). Upgrades are bought during play, and the permanent ones between lives (SURUS-042).

**In scope:** the decision, and updates to the cards it changes. **Out of scope:** building any of it.

**Start here:** SURUS-040, SURUS-041, SURUS-042, SURUS-052, SURUS-055 and SURUS-058. The hoarder's water is in `src/rules/upgrade_shop.gd`, and what a catch costs is in `src/hoarder/hoarder_phase.gd`.

**Practice:** short runs with an upgrade screen between them are a common shape for incremental games. A worker should bring the owner two or three named examples with sources before the decision.

**Depends on:** nothing. It can be decided at any time, and the play test (SURUS-023) may help.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The owner has said what happens when the hoarder's energy runs out
- [ ] #2 The owner has said whether the game has a real fail state
- [ ] #3 The owner has said what the hoarder's energy is, or that there is none
- [ ] #4 The answers are recorded as a decision with backlog decision, and every card that depends on this one is updated to match
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Examples for the decision, from web search summaries only. The pages themselves could not be opened from the build machine, so check before relying on details.

1. Nodebuster: short runs. Health drains faster the longer you stay. A run ends at zero health, at the boss, or when you quit. Then a skill tree. Beating the boss raises a prestige level. About 4 hours in all. https://higherplaingames.com/pc/nodebuster-review/ and https://www.incrementaldb.com/community/review/5808
2. Hungry Shark Evolution: a big creature that must keep eating, because health doubles as hunger. Coins buy upgrades. Bigger sharks are unlocked over many runs. https://www.levelwinner.com/hungry-shark-evolution-guide-2021-update-tips-tricks-strategies/
3. Kaiju Evolution Survivor: four size stages from microscopic to giant, about 20 minutes a run, permanent upgrades between runs. It looks like growth happens inside one run, but no source says so outright. https://store.steampowered.com/app/3412230/Kaiju_Evolution_Survivor/

Suggestion, not decided: small runs like 1 for the hoarder, inside a bigger life that ends as the leviathan. Water drains as energy. Running out leads to the upgrade screen. The merge into the leviathan is earned over several runs.
<!-- SECTION:NOTES:END -->
