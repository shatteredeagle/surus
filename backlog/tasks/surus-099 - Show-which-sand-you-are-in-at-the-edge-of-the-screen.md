---
id: SURUS-099
title: Show which sand you are in at the edge of the screen
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:58:43Z'
updated_date: '2026-12-25T23:45:28Z'
field_updated_at:
  content: '2026-12-25T23:45:28.606Z'
labels:
  - hoarder
  - ui
milestone: m-1
dependencies:
  - SURUS-089
  - SURUS-094
  - SURUS-095
priority: medium
type: feature
ordinal: 24970
workflow_history:
  - at: '2026-12-25T22:58:43Z'
    status: In Progress
  - at: '2026-12-25T23:12:00Z'
    checked: {ac: [1, 2, 3, 4], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
You should know at once when you have entered special sand, without anything in front of your view. The owner suggested a coloured edge: red for ringing sand, as an alert that you are making more noise, and brown for clay.

**Behaviour:** the edge of the screen takes a colour while you are in special sand. Ringing sand pulses red, clay is a steady brown, and a current is a pale blue. A small text line names the sand too.

**In scope:** a first version to try in the prototype, with its own on and off switch and its main numbers in the tuning panel. **Out of scope:** final look and sound, and use in other phases, until the owner has played it.

**Start here:** `src/hoarder/hazards/hazard_field.gd` holds all the hazards. Numbers are in `data/hoarder/hazards.tres`.

**Check it by:** tests in the real scene, `tools/soak.sh`, and `tools/capture.sh` frames with `tools/capture/hazards_tour.gd`.

**Practice:** coloured screen edges for status effects are common, for example in Overwatch according to a search excerpt. Accessibility guidelines say never to rely on colour alone, so the edges also differ in motion and there is a text line.

**OPEN:** does red read as being hurt? Ask the owner after playing. Suggested default: keep it, because the pulse only runs while you are in the sand.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Entering and leaving ringing sand, clay and a current changes the edge within half a second
- [x] #2 The middle of the screen stays clear, seen in captured frames
- [x] #3 The edges differ by motion or text as well as colour, and nothing flashes more than three times a second
- [x] #4 It can be switched off in the tuning panel, and then has no effect at all
- [ ] #5 The owner has played it and said keep, change or drop
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [x] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [x] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [x] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [x] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Ringing sand pulses once every 1.2 seconds, the others are steady, and a line of text names the sand. Evidence: tests/integration/test_hazards.gd and tests/unit/test_hazard_rules.gd (90 tests pass), 10 minutes of scripted play, frames from tools/capture/hazards_tour.gd looked at. Browser build loaded in Chromium with no errors. Not tried with sound, on a real graphics card, or by the owner yet. Homemade: see Practice.

Owner's first play: ringing sand is perfectly fine as it is. The owner did not say separately whether red reads as being hurt.
<!-- SECTION:NOTES:END -->
