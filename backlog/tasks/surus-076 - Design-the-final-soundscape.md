---
id: SURUS-076
title: Design the final soundscape
status: To Do
assignee: []
created_date: '2026-12-25T21:10:47Z'
updated_date: '2026-12-25T22:28:12Z'
field_updated_at:
  content: '2026-12-25T22:28:12.199Z'
labels:
  - audio
milestone: m-7
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Seeing by sound'
priority: medium
type: feature
ordinal: 76000
workflow_history:
  - at: '2026-12-25T21:10:47Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
With so little to see, the ears carry much of the game. Each area and creature needs its own voice, so that a player can find their way by ear. All sounds so far are stand-ins made from maths.

**In scope:** final sounds for every noise, area ambience, the burst and the menus. **Out of scope:** the leviathan's music (SURUS-062) and visible cues for sound (SURUS-061).

**Start here:** `src/hoarder/placeholder_sounds.gd` makes the stand-ins and `src/hoarder/noise_audio.gd` plays them. The full list of noises is in `src/rules/noise_event.gd`. Put sound files in `assets/audio/` (new) and record sources in `assets/CREDITS.md` (new, or from SURUS-075). Give each of the five areas in `src/hoarder/hoarder_world.gd` a quiet sound of its own.

**Check it by:** a test that every noise kind has a final sound and none is generated, a loudness check by script, and then real ears. Workers have no speakers, so ask the owner for a listening test: 20 clips, name each one.

**OPEN:** does area ambience count as noise for the listening sense? Suggested default: no, it is heard but does not draw. **OPEN:** where sounds come from. Suggested default: recordings in the public domain, and sounds made here.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 All placeholder sounds are replaced, and a test fails if a noise kind has none
- [ ] #2 In a listening test with eyes closed, a person names every creature and area correctly at least nine times out of ten
- [ ] #3 No sound clips or drowns out a hunter's warning, checked by a loudness script
- [ ] #4 Sounds still fall silent at exactly the distance where the maker can no longer be seen by sound
- [ ] #5 Sources and licences are recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
