---
id: SURUS-087
title: Show hunter noise as ripples that paint the area around it
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:38:14Z'
updated_date: '2026-12-25T22:54:16Z'
field_updated_at:
  status: '2026-12-25T22:42:41.211Z'
  assignee: '2026-12-25T22:42:41.211Z'
  content: '2026-12-25T22:54:16.465Z'
labels:
  - hoarder
milestone: m-1
dependencies:
  - SURUS-012
  - SURUS-013
  - SURUS-018
priority: high
type: feature
ordinal: 24700
workflow_history:
  - at: '2026-12-25T22:38:14Z'
    status: To Do
  - at: '2026-12-25T22:42:41Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T22:54:16Z'
    checked: {ac: [1, 2, 3, 4, 5, 6]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
You should be able to see how loud a hunter is, and its noise should show you the place it is in. The owner asked for things to be drawn by how much noise they make, and chose ripples over a shape that grows.

**Behaviour:** the hunter's shape always stays the same size, because in 3D a bigger shape could also just be a closer one. Each noise it makes sends out a ripple, wider the louder it is. As the ripple passes, it lights up the rock and water around the hunter.

**In scope:** ripples from hunters. **Out of scope:** hunters going dark (SURUS-088) and ripples from anything else.

**Start here:** `src/sound/echo_field.gd` and `src/sound/echo.gdshaderinc`. Today only pings light the surroundings. Any other noise lights only its maker. The field keeps the last 32 pings, and every pixel checks all of them.

**Main risk:** a hunter makes about one noise a second, and more when it hurries. In the ping list, those would push out the player's own pings, above all once echoes last forever. Keep ripples in a separate short list with their own fade. Every entry adds work for every pixel, so measure the cost in the browser.

**Check it by:** unit tests for the two lists, `tools/capture.sh` frames, and frame times in the browser with both lists full.

**Practice:** established. Search excerpts from reviews say that monsters in Stifled light up the area around them in a red pulse as they move, and that Mark of the Ninja marks each noise with a circle showing how far it carries.

**OPEN, values to tune:** how far ripples reach, how often they come and how long the painting lasts. Suggested start: up to 12 metres, one for each noise the hunter already makes, fading in 1.5 seconds, 8 kept at once.
**OPEN:** is a ripple seen when you are too far away to hear the hunter? Suggested default: no.
**OPEN:** do footsteps and the player's own dash paint too? Suggested default: no, only hunters at first.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Each hunter noise the player can hear sends out a ripple, and a louder noise makes a wider one
- [x] #2 The ripple lights rock and water around the hunter as it passes, in a colour that differs from the player's own pings
- [x] #3 The hunter's shape is the same size however loud it is
- [x] #4 However many ripples there are, none of the player's own pings disappears early, checked in tests
- [x] #5 Frame times in the browser with both lists full are in the notes, next to the times from before
- [x] #6 Reach, fading time and brightness are in the data file and on sliders in the tuning panel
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
Dependencies checked against the code: noise (012), echo drawing (013), the hunter (018) and the play verdict (024). It does not need SURUS-085: ripples follow the loudness of each noise, which exists already.

The owner approved building this before the play verdict on SURUS-023, so that the test build includes it. It no longer waits for SURUS-024.

Checked with tools/check.sh (74 tests), captures from tools/capture/hunter_ripples.gd and the browser build. Ripples have their own list of 8 and leave the 32 pings alone. Each one also draws a thin see-through bubble, because in open sand there is nothing for a ripple to light. Cost with the Compatibility renderer, which the browser uses, on a software renderer: 46.8 ms per frame with nothing, 66.4 with 32 pings, 73.7 with 32 pings and 8 ripples, so at worst 11 percent more. Not measured on a real graphics chip.
<!-- SECTION:NOTES:END -->
