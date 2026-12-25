---
id: SURUS-030
title: See the world by listening
status: To Do
assignee: []
created_date: '2026-12-25T21:10:30Z'
updated_date: '2026-12-25T22:28:25Z'
field_updated_at:
  content: '2026-12-25T22:28:25.075Z'
labels:
  - leviathan
  - sound-sense
milestone: m-2
dependencies:
  - SURUS-027
  - SURUS-025
  - SURUS-014
  - SURUS-028
references:
  - 'Design doc section: Seeing by sound'
priority: high
type: feature
ordinal: 30000
workflow_history:
  - at: '2026-12-25T21:10:30Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The leviathan sees what makes noise and nothing else. After a phase of active pinging, the player must now wait, listen and read the dark. The sense itself is decided.

**In scope:** listening in the leviathan scene, sounds for food fields, and one stand-in creature and one stand-in surface machine that make noise. **Out of scope:** speed loss (SURUS-031), hoarder pings (SURUS-032), own rumble (SURUS-033), real people and machines (SURUS-036). First read the decision made in SURUS-025.

**Start here:** the prototype's listen mode in `src/sound/echo_field.gd`. It already lights a registered maker when its noise is heard, but it is tied to hoarder stats, and so is `src/hoarder/noise_audio.gd`. Give both a small shared listener type instead of copying them. New noise kinds go in `src/rules/noise_event.gd`, with stand-in sounds in `src/hoarder/placeholder_sounds.gd`.

**Check it by:** integration tests like the two listening tests in `tests/integration/test_hoarder_phase.gd`, and captures with a field, a creature and a machine in range, then silent.

**OPEN:** how a whole field draws itself when heard. Suggested default: it glows as one soft cloud, brighter when denser, and fades between sounds.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Things that make a noise within hearing draw themselves and then fade, and silent things stay dark
- [ ] #2 Food fields, the stand-in creature and the stand-in machine each have their own sound, shape and colour
- [ ] #3 A field's sound tells the player roughly how dense it is
- [ ] #4 No input in this phase sends a ping, checked in a test
- [ ] #5 The hoarder phase still passes its own listening tests
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
