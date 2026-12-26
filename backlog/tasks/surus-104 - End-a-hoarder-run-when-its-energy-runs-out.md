---
id: SURUS-104
title: End a hoarder run when its energy runs out
status: Done
assignee:
  - '@claude'
created_date: '2026-12-26T14:22:55Z'
updated_date: '2026-12-26T14:44:20Z'
field_updated_at:
  status: '2026-12-26T14:44:20.313Z'
  assignee: '2026-12-26T14:44:20.172Z'
  content: '2026-12-26T14:44:20.313Z'
labels:
  - hoarder
  - rules
milestone: m-1
dependencies:
  - SURUS-024
decisions:
  - decision-7
priority: high
type: feature
ordinal: 24100
workflow_history:
  - at: '2026-12-26T14:22:55Z'
    status: To Do
  - at: '2026-12-26T14:44:20Z'
    from: To Do
    status: In Progress
  - at: '2026-12-26T14:44:20Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4, 5, 6], dod: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A hoarder run becomes short. Its own energy falls while you search, and when it is gone the run ends and pays out. The owner settled this on December 26, 2026.

**Behaviour:** energy falls all the time, and faster the longer the run lasts, so every run ends. Draining water adds to the water found on this run and gives back a little energy. Being caught takes half of the water found on this run. It never takes energy, never touches water from earlier runs, and never ends the run. When energy reaches zero, the water found is banked and added to this life's total.

**In scope:** the energy rule, water found on this run, banked water, this life's total, and the energy display. **Out of scope:** the screen that follows (the next new card), the merge (SURUS-055), saving (SURUS-045).

**Start here:** `src/rules/run_clock.gd` (new), `src/rules/run_tuning.gd` (new), `data/hoarder/run.tres` (new) and `tests/unit/test_run_clock.gd` (new). Water is earned and lost in `src/hoarder/hoarder_phase.gd`, and the share lost is `water_lost` in `data/hoarder/hunter.tres`. The display goes in `src/ui/hud.gd`.

**Check it by:** unit tests that run a list of drains and catches without a scene, then `tools/soak.sh`, and captures with energy full, low and empty.

**Practice:** a run limit kept apart from the money is established. Digseum ends a dig when stamina runs out, and stamina is not what you spend. Nodebuster drains health "faster and faster the longer you stay". Sources: https://web.phenixxgaming.com/2025/09/25/digseum-pc-review and https://higherplaingames.com/pc/nodebuster-review/

**OPEN:** how long a run lasts. Suggested default: about two and a half minutes on a fair route.
**OPEN:** does swimming gently save energy? Suggested default: no, because slow and quiet is already the safest way to play.
**OPEN:** is the map the same on each run? Suggested default: the same rock, with the water in new places.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Energy falls faster the longer a run lasts, and with unlimited water a run still ends, checked in a test
- [x] #2 Draining water adds to this run and gives back some energy, never above full
- [x] #3 Being caught takes half of the water found on this run, and never energy, banked water or the run itself, checked in a test
- [x] #4 At zero the run ends exactly once, and the water found is added to the bank and to the total for this life
- [x] #5 Energy and water can be told apart at a glance in captured frames, on a computer and on a phone
- [x] #6 All rates live in the data file and have sliders in the tuning panel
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
All stated defaults were built. Test players with all hazards, 10 seeds of 10 minutes: a run lasts about 126 seconds for the careful one, 134 for the middling one and 170 for the reckless one. Captures: tools/capture/run_loop.gd, and the browser build at iPhone size.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Runs end when energy is gone, and only then is the water safe.
<!-- SECTION:FINAL_SUMMARY:END -->
