---
id: SURUS-024
title: Turn the playtest results into defaults and cards
status: To Do
assignee: []
created_date: '2026-12-25T21:10:28Z'
updated_date: '2026-12-26T14:22:59Z'
field_updated_at:
  content: '2026-12-26T14:22:59.459Z'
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
- [ ] #1 The agreed slider values are the defaults in the data files, and Reset in the tuning panel returns to them
- [ ] #2 Swimming in sand and the rippling ceiling are each recorded as kept, changed or dropped, and decision-004 matches
- [ ] #3 Every problem in the play notes has a card or a recorded reason for none, including the four known points in the description
- [ ] #4 Soak results before and after any difficulty change are recorded in the notes
- [ ] #5 The live design doc is re-read, or the notes say it could not be opened, and affected cards are updated
- [ ] #6 If the verdict is not a pass, the next phase depends on the new fix cards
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
From the bots (SURUS-100): being caught costs a loud player too little. The reckless bot was caught about 14 times in 5 minutes and still bought about three times as many upgrades as the careful one. Settled by the owner on December 26, 2026: being caught costs half of the water found on this run, and water is only safe once the run ends. The new cards for the energy clock and the upgrade screen build that, so make no separate number change for it here.
<!-- SECTION:NOTES:END -->
