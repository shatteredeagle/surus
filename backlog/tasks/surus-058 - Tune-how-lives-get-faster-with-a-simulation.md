---
id: SURUS-058
title: Tune how lives get faster with a simulation
status: To Do
assignee: []
created_date: '2026-12-25T21:10:40Z'
updated_date: '2026-12-26T14:23:00Z'
field_updated_at:
  content: '2026-12-26T14:23:00.475Z'
labels:
  - economy
  - rules
milestone: m-5
dependencies:
  - SURUS-055
  - SURUS-054
references:
  - 'Design doc section: Open questions'
priority: medium
type: feature
ordinal: 58000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Later lives should reach the leviathan sooner and keep it alive longer. Nobody can play hundreds of lives by hand, so a simulated player shows the curve before anyone tunes it.

**In scope:** the simulation, a written pacing list, and new numbers in the data files. **Out of scope:** new upgrades, and planet pacing (SURUS-067 can reuse the tool).

**Start here:** `tools/soak.gd` plays a real scene fast, but hundreds of lives need rules only. Add `tools/simulate_lives.gd` (new) and `tools/simulate_lives.sh` (new). Drive the same rules the game uses: `src/rules/upgrade_shop.gd`, and the hunger, payout and life rules from SURUS-026, SURUS-040 and SURUS-052. Estimates such as water per minute go in `data/simulation/player.tres` (new). Take them from soak runs and play notes, and say how rough they are.

**Check it by:** comparing the first simulated lives with a real scripted life, and a short version of the run inside `tools/check.sh`.

**Settled as a first guess, to change after play:** about 20 minutes for the first life and 8 for the tenth. A first life could be six hoarder runs of about two and a half minutes, and 5 minutes as the leviathan. Ask the owner again after SURUS-063.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A headless script simulates at least 200 lives and prints time per phase and residue per life
- [ ] #2 It uses the real rules and data files, with its own guesses about the player kept apart in one data file
- [ ] #3 Its first life is within 25 percent of a real scripted life for each phase
- [ ] #4 Each new life reaches the leviathan sooner and lives longer as one, until the planet's limit
- [ ] #5 No single upgrade is always the best buy, or the exception is noted
- [ ] #6 Every permanent layer adds something new to do, checked against a written list in the notes
- [ ] #7 The report shows hoarder runs per life, and how far the first and tenth life are from 20 and 8 minutes
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:40Z by @claude

> How long should a first run last, and a late one? No default is stated in the doc.

Answered 2026-12-26T14:23:00Z

> A first guess settled by the owner on December 26, 2026, to change after play: about 20 minutes for the first life and 8 for the tenth.
<!-- SECTION:QUESTIONS:END -->
