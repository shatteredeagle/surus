---
id: SURUS-056
title: Add desert animals and settlement children as hunters
status: To Do
assignee: []
created_date: '2026-12-25T21:10:39Z'
updated_date: '2026-12-25T22:27:44Z'
field_updated_at:
  content: '2026-12-25T22:27:44.608Z'
labels:
  - hoarder
  - proposed
milestone: m-5
dependencies:
  - SURUS-051
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 56000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Nobody fears a hoarder. Proposed: small desert animals and children from the settlements hunt it. Each should ask for a different way of hiding, so the phase does not wear thin.

**In scope:** two kinds of hunter with their own behaviour, sound and numbers. **Out of scope:** final models (SURUS-075), final sounds (SURUS-076), per-planet threat lists (SURUS-064).

**Start here:** the present hunter: `src/rules/hunter_brain.gd` for decisions, `src/hoarder/hunter.gd` for the body, and `data/hoarder/hunter.tres` for numbers. Surface people already walk in `src/hoarder/walker.gd`. `src/hoarder/hoarder_phase.gd` creates one fixed hunter, so let it take a list.

**Check it by:** more cases in `tests/unit/test_hunter_brain.gd`, a soak run with both kinds, and captures from below of a child at work.

**OPEN:** how each one hunts. Suggested default: animals follow noise through the sand, so you hide by going quiet and moving away. Children stand still above, listen, and poke or dig where the sand bulges, so you hide by going deep. **OPEN:** what being caught by children costs. Suggested default: the same as now. They want your water, and nobody is shown hurting or being hurt.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Small animals hunt inside the sand, and children hunt from the surface and never enter it
- [ ] #2 A test shows a response that escapes one kind but not the other, in both directions
- [ ] #3 With only their sounds, a listener can tell which is near, and the owner is asked to confirm it on this card
- [ ] #4 Each kind is described by its own data file, and the scene takes a list of hunters
- [ ] #5 No name, look or text is taken from Dune
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
