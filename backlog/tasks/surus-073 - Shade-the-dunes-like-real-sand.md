---
id: SURUS-073
title: Shade the dunes like real sand
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T22:28:12Z'
field_updated_at:
  content: '2026-12-25T22:28:12.016Z'
labels:
  - art
  - sand
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Checked against established practice'
priority: medium
type: feature
ordinal: 73000
workflow_history:
  - at: '2026-12-25T21:10:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
When the leviathan breaks the surface, the dunes should look like real sand in low sun. How Journey drew its sand is public knowledge: fine grain, light along the edges, sparkle and wind ripples. Learn from the techniques, but do not copy its style.

**In scope:** the sand shader above ground and its settings. **Out of scope:** the shape and movement of dunes (SURUS-035), trails (SURUS-074), the underground (SURUS-072).

**Start here:** the surface chosen in SURUS-035, `src/leviathan/dunes.gd` (from SURUS-035). Put the shader in `src/leviathan/sand.gdshader` (new) and its material in `data/leviathan/sand_material.tres` (new). The wind ridges in `src/hoarder/surface.gdshader` can be reused, so that above and below look like the same sand. Each part should work alone, with its own strength.

**Check it by:** captures with each part switched on alone, then all together, and a slow camera move saved as a series of frames to look for shimmer. Check the browser renderer as well.

**OPEN:** time of day and colour. Suggested default: low, warm sun with long shadows, using the surface colour in `src/sound/palette.gd`. Other planets may change it through their planet file.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Grain, rim light, glitter and wind ripples each work and can be tuned or switched off separately
- [ ] #2 A slow camera move saved frame by frame shows no shimmer or crawling patterns
- [ ] #3 Wind ripples follow the slope and do not stretch on steep dunes
- [ ] #4 The sand looks right from the leviathan's distance and close to the ground
- [ ] #5 The owner agrees on this card that the look is its own next to Journey
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
