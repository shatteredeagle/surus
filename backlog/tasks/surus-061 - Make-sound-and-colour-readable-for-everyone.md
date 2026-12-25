---
id: SURUS-061
title: Make sound and colour readable for everyone
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T22:27:45Z'
field_updated_at:
  content: '2026-12-25T22:27:45.353Z'
labels:
  - ui
  - sound-sense
  - proposed
milestone: m-5
dependencies:
  - SURUS-059
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 61000
workflow_history:
  - at: '2026-12-25T21:10:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The display is made of sound and colour. Players with hearing loss or colour blindness could be shut out of the core mechanic. This card was added by the project and is not in the design, so it is proposed.

**In scope:** a second cue for every colour, a visible cue for every sound that matters, and settings for flashes and brightness. **Out of scope:** rebinding (SURUS-060), translation, and spoken text.

**Start here:** the five meanings in `src/sound/palette.gd` and the shader in `src/sound/echo_body.gdshader`, where each meaning could get its own grain or pulse. Noises are listed in `src/rules/noise_event.gd`, so a small edge-of-screen marker can listen to the same bus. Settings go in the screen from SURUS-059.

**Watch out:** a marker may show only noises the player could hear, from the place they were made. Otherwise it gives more than the sound does.

**Check it by:** captures turned to grey and passed through colour-blindness filters, and a scripted check that every noise kind has a visible cue.

**OPEN:** are the sound markers on by default? Suggested default: off, but offered on first start. **Needs a person:** one life with the sound off.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Water, danger, food and rock can be told apart in grey captures
- [ ] #2 Every noise kind that matters for play has a visible cue, checked in a test that fails when a new kind lacks one
- [ ] #3 A cue never shows a noise the player could not hear
- [ ] #4 The game can be finished with the sound off, and a person has tried it
- [ ] #5 Flashing and brightness can be reduced, and with reduced flashing no part of the screen flashes more than three times a second
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
