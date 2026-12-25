---
id: SURUS-072
title: Give the underground its final look
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T22:27:47Z'
field_updated_at:
  content: '2026-12-25T22:27:47.041Z'
labels:
  - art
  - sound-sense
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Sand view and graphics'
priority: medium
type: feature
ordinal: 72000
workflow_history:
  - at: '2026-12-25T21:10:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The gray box proves the feel. The final look must be beautiful and still just as readable in near darkness. The common complaint about dark games is that every place looks the same.

**In scope:** rock, water, light, echoes, glow and the surface seen from below, in all three phases underground. **Out of scope:** dunes above ground (SURUS-073), trails (SURUS-074), creatures (SURUS-075), quality settings (SURUS-077).

**Start here:** the shared light in `src/sound/echo.gdshaderinc`, `src/sound/echo_body.gdshader` and `src/hoarder/surface.gdshader`. Shapes are built in code in `src/hoarder/hoarder_world.gd`. Keep its five areas and their rough outlines, because players find their way by them. Keep what the owner liked: things stay unseen until pinged, and show dark against the bright surface.

**Check it by:** `tools/capture.sh` with `tools/capture/landmarks.gd` and `tools/capture/hoarder_tour.gd`, before and after, side by side. Look at the browser version too, because it uses another renderer.

**OPEN:** the art direction. The design gives only a mood: near darkness, sound as light, some abstraction welcome. Suggested default: make three small style frames first, and ask the owner to pick one on this card before going further.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The owner has picked a direction from style frames, and the choice is recorded on this card
- [ ] #2 Echoes, glow and listening share one visual language: the same grain, fade and meaning of colours
- [ ] #3 Each area is recognisable by its shape in a capture without colour
- [ ] #4 Side-by-side captures show nothing readable in the gray box was lost, in desktop and browser renderers
- [ ] #5 The slowest view holds 60 frames per second on the MacBook, measured by the owner with steps given on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
