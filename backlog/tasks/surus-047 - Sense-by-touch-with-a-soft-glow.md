---
id: SURUS-047
title: Sense by touch with a soft glow
status: To Do
assignee: []
created_date: '2026-12-25T21:10:36Z'
updated_date: '2026-12-26T14:22:59Z'
field_updated_at:
  content: '2026-12-26T14:22:59.866Z'
labels:
  - mote
  - sound-sense
milestone: m-4
dependencies:
  - SURUS-046
references:
  - 'Design doc section: Seeing by sound'
priority: low
type: feature
ordinal: 47000
workflow_history:
  - at: '2026-12-25T21:10:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
> **Parked by the owner on December 26, 2026. Do not build.** The mote phase was replayed every life and did only one job, which the burst now does. Look at it again after SURUS-063, perhaps as an opening that is played once.

Decided: motes only feel what is right around them. The sense should be close and warm, in contrast to the hoarder's sharp pings. It teaches the player that this world is met through senses, before sound becomes the display.

**In scope:** the glow around the mote, and the soft response when something is touched. **Out of scope:** what touching gives you (SURUS-048), hazards and their early signs (SURUS-049), teaching the sense (SURUS-057).

**Start here:** a small shader, `src/mote/touch_glow.gdshader` (new), that brightens things by their distance to the mote. The nearby glow in `src/sound/echo_body.gdshader` works the same way and can be the model. Keep the meaning of colours from `src/sound/palette.gd`. Do not add a noise bus to this scene: there is no ping and no noise here. The radius goes in `data/mote/tuning.tres` (from SURUS-046), and SURUS-050 may widen it.

**Check it by:** an integration test that this phase creates no noise, and captures with things inside, at the edge of and outside the glow.

**OPEN:** how far the glow reaches. Suggested default: about four body lengths, with a soft edge. The blurred layer below stays visible as shapes only.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Only things within the touch radius are visible in the mote's own layer, in a soft glow with no hard edge
- [ ] #2 Things light up gently on contact and settle within about a second
- [ ] #3 There is no ping input and no noise event in this phase, checked in a test
- [ ] #4 The radius is set in the data file
- [ ] #5 Next to a hoarder capture, the light looks clearly warmer and closer
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
