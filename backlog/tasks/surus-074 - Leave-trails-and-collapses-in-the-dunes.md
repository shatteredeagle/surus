---
id: SURUS-074
title: Leave trails and collapses in the dunes
status: To Do
assignee: []
created_date: '2026-12-25T21:10:46Z'
updated_date: '2026-12-25T22:28:12Z'
field_updated_at:
  content: '2026-12-25T22:28:12.105Z'
labels:
  - art
  - sand
milestone: m-7
dependencies:
  - SURUS-073
references:
  - 'Design doc section: How to represent the sand'
priority: medium
type: feature
ordinal: 74000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The desert should remember you for a while. The leviathan ploughs a furrow, and the hoarder leaves a thin ridge. Both slowly settle. The sand moving with you is decided. Simulating grains is ruled out.

**In scope:** a trail texture, a detailed mesh near the camera, collapse and settling. **Out of scope:** tunnels that stay open underground, which are held in reserve, and sand shading (SURUS-073).

**Start here:** the established method stores the height change of the sand in a texture, and uses a fine mesh only close to the player. It replaces the simple bulge in `src/hoarder/desert_surface.gd` and `src/hoarder/surface.gdshader`, and the bulge in `src/leviathan/dunes.gd` (from SURUS-035). Add `src/sand/trail_map.gd` (new), shared by both phases. Footstep ripples must keep working.

**Check it by:** integration tests like the existing bulge test in `tests/integration/test_hoarder_phase.gd`, a capture that leaves an area and comes back after a minute, and frame times.

**OPEN:** do trails matter for play, or only for looks? Suggested default: looks only, since hunters react to noise. **Needs the owner:** the cost on the MacBook. Give exact steps on this card.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The leviathan and hoarder leave trails of different width and depth that settle over a time set in data
- [ ] #2 Trails persist beyond the camera's view for at least a minute
- [ ] #3 Dunes cave in where the leviathan dives, and leave no holes or spikes in the mesh
- [ ] #4 Footstep ripples and the hoarder's bulge still work
- [ ] #5 The cost per frame is measured on the MacBook and recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
