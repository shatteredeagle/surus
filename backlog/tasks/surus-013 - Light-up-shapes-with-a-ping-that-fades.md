---
id: SURUS-013
title: Light up shapes with a ping that fades
status: Done
assignee: []
created_date: '2026-12-25T21:10:24Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:44.933Z'
  content: '2026-12-25T21:32:59.305Z'
labels:
  - sound-sense
milestone: m-1
dependencies:
  - SURUS-011
  - SURUS-010
  - SURUS-012
references:
  - 'Design doc section: Seeing by sound'
modified_files:
  - src/sound/echo.gdshaderinc
  - src/sound/echo_body.gdshader
  - src/sound/echo_field.gd
  - src/sound/echo_body.gd
  - src/sound/palette.gd
priority: high
type: feature
ordinal: 13000
workflow_history:
  - at: '2026-12-25T21:10:24Z'
    status: To Do
  - at: '2026-12-25T21:27:44Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The game is played in near darkness and sound is the display. A growing ring that brightens what it touches is an established technique. Colour should carry meaning: one each for water, danger, food and rock.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A ping spreads outward at a visible speed and lights only what it has reached
- [x] #2 Lit shapes fade over an adjustable time, from one second to never
- [x] #3 Rock, water and danger show in clearly different colours
- [x] #4 Several pings can overlap without cancelling each other
- [x] #5 Every ping is also a noise that creatures can hear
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
DoD 1: tools/check.sh passes locally; CI has not run yet, see SURUS-005.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Growing-sphere pings light surfaces per pixel, fade over an adjustable time or never, and overlap (the last 32 are kept). Rock grey, water blue, danger red. Expanding scan rings are established; this lights each surface directly instead of a full-screen pass, so each thing can have its own colour and fade. Moving things fade within 1.6 seconds so a ping never tracks them live.
<!-- SECTION:FINAL_SUMMARY:END -->
