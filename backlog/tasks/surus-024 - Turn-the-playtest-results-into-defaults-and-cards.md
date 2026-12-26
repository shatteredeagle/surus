---
id: SURUS-024
title: Turn the playtest results into defaults and cards
status: Done
assignee:
  - '@claude'
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-26T14:44:19Z'
field_updated_at:
  status: '2026-12-26T14:44:19.811Z'
  assignee: '2026-12-26T14:44:19.673Z'
  content: '2026-12-26T14:44:19.812Z'
labels:
  - tooling
milestone: m-1
dependencies:
  - SURUS-023
references:
  - 'Design doc section: First prototype'
priority: high
type: task
ordinal: 24000
workflow_history:
  - at: '2026-12-25T21:10:28Z'
    status: To Do
  - at: '2026-12-26T14:44:19Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T14:44:19Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A verdict that stays in chat is lost to the next worker. This card moves the owner's answers from SURUS-023 into data files, decisions and cards, so the next phase starts from the agreed feel.

**In scope:** new default values, small number changes for difficulty, decisions, and updates to cards. **Out of scope:** building new features, which get their own cards, and the leviathan (SURUS-026 onward).

**Start here:** the notes and comments on SURUS-023. Slider defaults live in `data/hoarder/tuning.tres`. Hunter numbers live in `data/hoarder/hunter.tres` and prices in `data/hoarder/upgrades/`. The two homemade ideas are in decision-004, `src/hoarder/hoarder.gd` and `src/hoarder/desert_surface.gd`.

**Known points to settle:** early feedback said the hunter is easy to escape and the water easy to find. Looking steeply down gives no sense of up. A scripted player ended with about 3.9 times the starting hearing range. Keep two things the owner liked: things stay unseen until pinged, and show dark against the bright surface from below.

**Check it by:** `tools/soak.sh` before and after, comparing pockets, chases and catches. Then run `tools/capture.sh` with `tools/capture/hoarder_tour.gd` and look at the frames.

**If the verdict is not a pass:** write cards for the movement or view change, make SURUS-025, SURUS-026 and SURUS-027 depend on them, and stop.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The agreed slider values are the defaults in the data files, and Reset in the tuning panel returns to them
- [x] #2 Swimming in sand and the rippling ceiling are each recorded as kept, changed or dropped, and decision-004 matches
- [x] #3 Every problem in the play notes has a card or a recorded reason for none, including the four known points in the description
- [x] #4 Soak results before and after any difficulty change are recorded in the notes
- [x] #5 The live design doc is re-read, or the notes say it could not be opened, and affected cards are updated
- [x] #6 If the verdict is not a pass, the next phase depends on the new fix cards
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
From the bots (SURUS-100): being caught costs a loud player too little. The reckless bot was caught about 14 times in 5 minutes and still bought about three times as many upgrades as the careful one. Settled by the owner on December 26, 2026: being caught costs half of the water found on this run, and water is only safe once the run ends. The new cards for the energy clock and the upgrade screen build that, so make no separate number change for it here.

Defaults: none changed, because no slider values were sent.
Swimming in sand: kept, and decision-004 is accepted. Rippling ceiling: kept because the game passed with it; the owner did not speak of it separately and can still change it.
Problems: hunter too easy, SURUS-085. Water too easy, now limited by energy, SURUS-104. No sense of up when looking steeply down: no card, because it did not come up in play. Upgrades too strong: one level of each per visit now, SURUS-105.
Soak, 10 minutes, before the energy clock: 70 pockets, 30 upgrades, 43 chases, 32 catches. After it: Soak: 10 min, 3 runs, 62 pockets, 6 upgrades, 28 chases, 21 catches
The design doc was re-read. It still tells of three phases and upgrades bought during a run. Decision-007 is newer and wins.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
The verdict is in the cards and decisions. No numbers changed.
<!-- SECTION:FINAL_SUMMARY:END -->
