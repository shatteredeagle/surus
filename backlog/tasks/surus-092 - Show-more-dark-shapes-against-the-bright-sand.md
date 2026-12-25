---
id: SURUS-092
title: Show more dark shapes against the bright sand
status: To Do
assignee: []
created_date: '2026-12-25T22:42:39Z'
labels:
  - art
milestone: m-7
dependencies:
  - SURUS-024
priority: low
type: feature
ordinal: 71500
workflow_history:
  - at: '2026-12-25T22:42:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner likes how things passing overhead show as dark shapes against the bright sand. It was a happy accident, and the owner would like more of it, seen from below and from the sides. This is something to keep in mind and is not urgent.

**In scope:** finding places where a dark shape against a brighter background says something useful, and trying two or three. **Out of scope:** the final look of the underground (SURUS-072), and keeping the present effect safe, which SURUS-024 and SURUS-083 already cover.

**Start here:** `src/hoarder/surface.gdshader` draws the bright surface, and `src/sound/echo.gdshaderinc` the light on everything else. Only the surface glows by itself today, so nothing can stand dark against the sides.

**Check it by:** `tools/capture.sh` frames from below and from the side, next to frames from before.

**Practice:** dark shapes against a bright background are a long-established way to make things readable.

**OPEN:** what is bright at the sides. Suggested default: a faint glow in the sand toward the outer edge of a lit area, so a shape in front of it stands out.
**OPEN:** does this make hunters too easy to see, now that quiet ones should go dark (SURUS-088)? Suggested default: hunters stay an exception near the surface only.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Captured frames show a readable dark shape from below and one from the side, without a ping
- [ ] #2 Things away from a bright background still stay unseen until a ping
- [ ] #3 Hunters are not easier to find than before, unless the owner wants that
- [ ] #4 The owner has seen the frames and said which to keep
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
