---
id: SURUS-035
title: Break through bright dunes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:32Z'
updated_date: '2026-12-25T22:28:25Z'
field_updated_at:
  content: '2026-12-25T22:28:25.159Z'
labels:
  - leviathan
  - sand
milestone: m-2
dependencies:
  - SURUS-027
  - SURUS-030
references:
  - 'Design doc section: How to represent the sand'
priority: medium
type: feature
ordinal: 35000
workflow_history:
  - at: '2026-12-25T21:10:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Going from near darkness to bright dunes that bulge and collapse is the leviathan's big moment. It should feel like release after a long dive.

**In scope:** breaking the surface and diving again, a bright world above, dunes that bulge and cave in, and choosing how dunes are built. **Out of scope:** final sand shading (SURUS-073), lasting trails (SURUS-074), people and machines (SURUS-036).

**Start here:** the hoarder's ceiling in `src/hoarder/desert_surface.gd` and `src/hoarder/surface.gdshader`, which already lift a mesh in the shader. It is only seen from below, and here it needs both sides. The new surface goes in `src/leviathan/dunes.gd` (new).

**Measure first:** Terrain3D holds large dunes, but its docs do not say what changing them every frame costs. It is also a native extension, and the browser build has extensions switched off in `export_presets.cfg`. Proposed split to test: lasting shapes in the terrain, the moving bulge in a texture. Only add Terrain3D if the numbers show the need.

**Check it by:** a capture sequence of bulge, breach, bright view and dive, and frame times for both options.

**OPEN:** how hearing works above ground. The design does not say. Suggested default: open air carries sound badly, so hearing range halves while surfaced, but daylight shows everything.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The leviathan can break the surface and dive again without a loading pause
- [ ] #2 Dunes bulge before the breach and collapse after it, seen in a capture sequence
- [ ] #3 Moving between dark and bright is smooth and never a sudden full-white flash
- [ ] #4 A measured comparison of Terrain3D and a plain displaced mesh on Godot 4.8, including the browser build, is recorded as a decision
- [ ] #5 Hearing above ground follows one rule set in data: the owner's answer, or the stated default
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
