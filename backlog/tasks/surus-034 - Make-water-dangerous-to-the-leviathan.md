---
id: SURUS-034
title: Make water dangerous to the leviathan
status: To Do
assignee: []
created_date: '2026-12-25T21:10:31Z'
updated_date: '2026-12-25T22:27:41Z'
field_updated_at:
  content: '2026-12-25T22:27:41.289Z'
labels:
  - leviathan
  - proposed
milestone: m-2
dependencies:
  - SURUS-028
  - SURUS-030
references:
  - 'Design doc section: The three phases'
priority: medium
type: feature
ordinal: 34000
workflow_history:
  - at: '2026-12-25T21:10:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Water is what the hoarder craves and what hurts the leviathan. The same blue glow that meant reward now means danger. This reversal is proposed.

**Behaviour:** pockets of water lie among the food. Getting near one gives a clear warning. Touching it drains energy fast until you leave. It never kills at once.

**In scope:** water hazards, warning, damage and safe placement. **Out of scope:** changes to the hoarder's water, and planets with more water (SURUS-064).

**Start here:** `src/hoarder/water_pocket.gd` and its look, which must stay recognisable, and the water colour in `src/sound/palette.gd`. The energy loss goes through `src/rules/hunger_clock.gd` (from SURUS-026). For keeping routes open, reuse the free-place search idea in `src/hoarder/water_field.gd`.

**Check it by:** a unit test for the energy loss, a layout test over many seeds, and captures of the warning.

**OPEN:** water is silent, and the leviathan only listens. How is it noticed? Suggested default: water gives off a faint trickling noise that is heard a little beyond its edge, so it shows by the usual rules.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Touching water costs energy at a rate set in data, and stops when you leave
- [ ] #2 A warning is seen and heard before contact, early enough to turn away at cruising speed
- [ ] #3 Water keeps the shape and colour it had for the hoarder, checked side by side in captures
- [ ] #4 For at least 100 generated layouts, a test finds a route around water to every food field
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
