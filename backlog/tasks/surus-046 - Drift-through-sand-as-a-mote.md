---
id: SURUS-046
title: Drift through sand as a mote
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-26T14:22:59Z'
field_updated_at:
  content: '2026-12-26T14:22:59.766Z'
labels:
  - mote
milestone: m-4
dependencies:
  - SURUS-039
  - SURUS-063
references:
  - 'Design doc section: The three phases'
priority: low
type: feature
ordinal: 46000
workflow_history:
  - at: '2026-12-25T21:10:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

The game opens here. Decided: the mood is calm, and you drift. Proposed: the current carries you and you steer gently. flOw and the first stage of Spore are the references. This phase can be completely abstract.

**In scope:** the scene, the current, gentle steering, drifting layers and the view. **Out of scope:** what you can feel (SURUS-047), absorbing and joining (SURUS-048), hazards (SURUS-049), final art (SURUS-072).

**Start here:** `src/mote/mote_phase.tscn` (new), `src/mote/mote.gd` (new), `src/rules/drift_motion.gd` (new), `src/rules/mote_tuning.gd` (new) and `data/mote/tuning.tres` (new). `src/rules/burrow_motion.gd` shows frame-rate independent movement, but here the current sets the speed and input only bends the path. Add the scene to the start list made in SURUS-027. Each phase has its own scale (decision-005).

**Check it by:** `tests/unit/test_drift_motion.gd` (new), a scripted 30 seconds with no input, and captures from `tools/capture/mote_tour.gd` (new).

**OPEN:** can the player change layers? The proposed view is a fixed camera looking down, with the layer below as a blur. Suggested default: yes, burrow sinks one layer and letting go rises slowly.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A current moves the mote without input, and steering bends its path but cannot stop or reverse the current
- [ ] #2 The camera looks straight down on drifting layers, with the next layer visible as a blur
- [ ] #3 Thirty seconds without input is safe: a scripted run hits nothing, gets stuck nowhere and stays in the play space
- [ ] #4 The phase has its own scene and scale, and its numbers live in a data file
- [ ] #5 The movement gives the same result at different frame rates, checked in a test
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
