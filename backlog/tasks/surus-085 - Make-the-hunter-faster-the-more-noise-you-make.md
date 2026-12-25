---
id: SURUS-085
title: Make the hunter faster the more noise you make
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:30:45Z'
updated_date: '2026-12-25T22:54:16Z'
field_updated_at:
  status: '2026-12-25T22:42:40.623Z'
  assignee: '2026-12-25T22:42:40.623Z'
  content: '2026-12-25T22:54:16.275Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-012
  - SURUS-018
priority: high
type: feature
ordinal: 24500
workflow_history:
  - at: '2026-12-25T22:30:46Z'
    status: To Do
  - at: '2026-12-25T22:42:40Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T22:54:16Z'
    checked: {ac: [1, 2, 3, 4, 5, 7]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner found the hunter far too easy to outrun: it can be escaped almost at once, even at the start. The owner's idea is that **the more noise you have made recently, the faster it moves**. Being loud then becomes a real risk, and going quiet becomes a real way out.

**Behaviour:** noise adds up to one "recent noise" value, which drains away over time. The hunter's chasing speed follows it on a smooth gradient, with no bands or sudden steps. When you go quiet, it eases off gradually.

**Settled by the owner:** burrowing fast makes noise. Louder the faster you go, and silent when you coast or drift.

**In scope:** burrowing noise, the noise value, the speed curve and their settings. **Out of scope:** water spacing, ping range and draining loudness (SURUS-024), new hunters (SURUS-056), and the dash (SURUS-086).

**Start here:** add `src/rules/recent_noise.gd` (new). `HunterBrain.speed()` in `src/rules/hunter_brain.gd` sets the speed. Settings go in `src/rules/hunter_tuning.gd` and `data/hoarder/hunter.tres`. Today the hoarder makes noise only by pinging and draining. Burrowing noise needs a new kind in `src/rules/noise_event.gd`, sent from `src/hoarder/hoarder_phase.gd` through the bus, and a quiet placeholder sound in `src/hoarder/noise_audio.gd`.

**Check it by:** `tests/unit/test_recent_noise.gd` (new), then `tools/soak.sh` before and after, comparing chases and catches.

**Practice:** games such as Alien: Isolation let noise drive how a hunter behaves, and a value that fills and drains is common. No source was found for tying speed itself to noise on a smooth curve, so treat that part as homemade.

**OPEN, values to tune:** lowest speed, highest speed, how long "recently" lasts, and the shape of the curve. Suggested start: 7 to 11 metres per second (you burrow at 9), about 6 seconds, a straight line.
**OPEN:** does this replace the flat increase from 7.5 to 9 that was suggested earlier? Suggested default: yes.
**OPEN:** does noise the hunter could not hear count? Suggested default: no, only what it heard, so distance still protects you.
**OPEN:** the speed at which burrowing starts to be heard, and how far it carries. Suggested start: from half of full speed, reaching 18 metres at full speed.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Each noise the hunter hears raises a recent-noise value, louder noise by more, and the value drains smoothly to zero in silence, checked in tests
- [x] #2 Chasing speed rises smoothly with that value between a lowest and a highest speed, and a test finds no jump anywhere along the range
- [x] #3 After repeated pings, the hunter catches up with a hoarder that has no speed upgrade and moves in a straight line
- [x] #4 After the player goes quiet and leaves the place it heard, the hunter slows down and loses them
- [x] #5 Lowest speed, highest speed, fading time and curve are in the data file, and can be changed in the tuning panel
- [ ] #6 Soak results before and after are in the notes, and the owner has played it and judged the difficulty
- [x] #7 Burrowing faster than a set speed makes noise that the hunter hears, louder with speed, and coasting or drifting is silent, checked in tests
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
The owner approved building this before the play verdict on SURUS-023, so that the test build includes it. It no longer waits for SURUS-024.

Checked with tools/check.sh (74 tests), captures from tools/capture/hunter_ripples.gd and the browser build. Soak, same scripted player: before 84 chases and 20 catches, after 47 chases and 29 catches in 10 minutes. Starting values: 7 to 11 m/s, noise forgotten in 6 s, an even curve. Burrowing is silent below half speed and heard within 18 m at full speed, in practice 25 m by the hunter. The hunter now goes on to a quieter sound it heard on the way, or it would stop and search at every ping. A noisy hoarder in a straight line is caught after about 45 metres. On a keyboard, burrowing is all or nothing, so being quiet means tapping W or drifting. Still open: the owner plays it and judges the difficulty.
<!-- SECTION:NOTES:END -->
