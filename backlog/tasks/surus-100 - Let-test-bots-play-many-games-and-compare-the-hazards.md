---
id: SURUS-100
title: Let test bots play many games and compare the hazards
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T23:17:43Z'
updated_date: '2026-12-25T23:29:20Z'
field_updated_at:
  labels: '2026-12-25T23:17:50.317Z'
  content: '2026-12-25T23:29:20.602Z'
labels:
  - tooling
  - homemade
milestone: m-1
dependencies:
  - SURUS-022
  - SURUS-085
  - SURUS-086
  - SURUS-089
  - SURUS-093
  - SURUS-094
  - SURUS-095
  - SURUS-096
  - SURUS-097
  - SURUS-098
priority: high
type: feature
ordinal: 24980
workflow_history:
  - at: '2026-12-25T23:17:43Z'
    status: In Progress
  - at: '2026-12-25T23:29:20Z'
    checked: {ac: [1, 2, 3, 4, 5, 6], dod: [2, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner wants the game driven and tested without waiting for a person, and many tests side by side, so that development goes quickly.

**Behaviour:** `tools/bots.sh` plays many games with three kinds of player: careful, middling and reckless. It plays with no hazards, with each hazard alone, and with all of them, because hazards can be fine alone and unfair together. It then prints one short comparison.

**In scope:** the hoarder prototype. **Out of scope:** other phases, learning bots, and running it on every push.

**Start here:** `tools/bots/bot_player.gd` plays, `bot_style.gd` holds the styles, `bot_memory.gd` holds what a bot knows, and `run_bots.py` runs the games side by side and compares them. A new hazard switch goes in the lists in `run_bot.gd` and `run_bots.py`.

**Fairness:** a bot knows only what a ping showed it or what it could hear. A bot that knew everything could not be fooled by walls or ghosts.

**Limits:** bots show too easy, too hard or broken. They cannot show whether it is fun. They also steer and react better than people in some ways and worse in others.

**Check it by:** `tests/unit/test_bots.gd`, and playing the same game twice, which must give the same result.

**Practice:** simulated players are an established way to test balance. Researchers with Electronic Arts used agents on The Sims Mobile (arXiv 1811.06962), and a second paper from there warns that agents with superhuman reactions play in an unrealistic style (arXiv 1903.10545). Godot's own `--headless` and `--fixed-fps` run it without waiting for real time. Our three styles and their numbers are homemade.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Three styles of player each finish games in every hazard group without errors
- [x] #2 A bot learns of water, ghosts, ringing sand and hunters only through pings and hearing
- [x] #3 The same hazards, style and seed give the same result twice
- [x] #4 Games run side by side, and a script error in any game makes the whole run fail
- [x] #5 The report compares each hazard with none on the same seeds, and marks only differences that chance does not explain
- [x] #6 The first full comparison is in the notes
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
First full comparison, 648 games of 5 minutes, 24 seeds per cell. Only differences larger than chance are named.
1. Being loud pays. With no hazards the reckless bot was caught 13.8 times a game, and still found 342 water and bought 19 upgrades. The careful bot was caught 1.2 times and bought 6.5. Bots spend water the moment they can, so being caught costs them little. People may save up and lose more.
2. No single hazard changed how often any style was caught. With all of them the reckless bot was caught slightly less, 11.6 times, not more.
3. Sereth ghosts cost the reckless bot 39 water, all hazards together 73. Ringing sand cost the middling bot 45, mostly by making it steer around, since it rang less than once a game.
4. Ringing sand is met rarely: 1.2 rings in 5 minutes for the bot that does not avoid it.
5. Nothing broke. The longest a bot was stuck in one game was 20 seconds, in a run with currents.
Bots cannot tell a wavering ghost from water, and do not use clay or currents on purpose, so those help real players more than shown here.
Evidence: tests/unit/test_bots.gd, the same game played twice gave the same result, and a deliberate script error made tools/bots.sh fail. tools/check.sh passes with 94 tests and now plays six short bot games. DoD 3 does not apply, because nothing visible changed.
<!-- SECTION:NOTES:END -->
