---
id: SURUS-049
title: Add things to avoid in the drift
status: To Do
assignee: []
created_date: '2026-12-25T21:10:37Z'
updated_date: '2026-12-26T14:23:00Z'
field_updated_at:
  content: '2026-12-26T14:23:00.069Z'
labels:
  - mote
  - proposed
milestone: m-4
dependencies:
  - SURUS-048
references:
  - 'Design doc section: The three phases'
priority: low
type: feature
ordinal: 49000
workflow_history:
  - at: '2026-12-25T21:10:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

Decided: there are still some things to avoid. Proposed: pressure is almost none. Hazards should make the player pay attention without ending the calm. The proposed ones stir the sand: a burrowing animal, or a larger filter feeder.

**In scope:** two hazards, their early signs and what a hit costs. **Out of scope:** the hoarder's hunters (SURUS-056), harder mote phases on other planets (SURUS-068), final looks (SURUS-075).

**Start here:** `src/mote/hazard.gd` (new), with numbers in `data/mote/hazards.tres` (new). Lost motes go through `src/rules/joining.gd` (from SURUS-048). The sign must reach the player before the touch glow does, for example grains that start to swirl, or a shadow in the blurred layer below. There is no noise in this phase, but ordinary sound effects are fine.

**Check it by:** unit tests for the cost, a scripted careless player that never avoids anything, and captures of each early sign.

**OPEN:** what a hit costs. Suggested default: a fifth of the joined motes scatter close by and can be joined again.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 At least two hazards exist, they behave differently, and each gives a sign at least two seconds before it can hit
- [ ] #2 Being hit costs some joined motes, set in data, and never ends the run
- [ ] #3 A scripted player that never avoids anything still finishes the phase, in at most twice the usual time
- [ ] #4 Nothing appears directly on top of the player
- [ ] #5 No hazard uses a sudden loud sound or a full-screen flash
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
