---
id: SURUS-062
title: Make the music swell with speed
status: To Do
assignee: []
created_date: '2026-12-25T21:10:41Z'
updated_date: '2026-12-25T22:27:45Z'
field_updated_at:
  content: '2026-12-25T22:27:45.498Z'
labels:
  - audio
milestone: m-5
dependencies:
  - SURUS-031
  - SURUS-052
references:
  - 'Design doc section: Reactive music'
priority: medium
type: feature
ordinal: 62000
workflow_history:
  - at: '2026-12-25T21:10:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner's idea: the music swells as the leviathan accelerates and eases off as it slows. Proposed: the desert's own sounds fade as the music grows, so the player also hears what speed costs.

**In scope:** a layered track, the link to speed and the balance with other sounds. **Out of scope:** music for the other phases, and the final soundscape (SURUS-076).

**Start here:** Godot's `AudioStreamSynchronized` plays layers in time with each other, so no add-on is needed. Add `src/sound/speed_music.gd` (new) and put the layer rule in `src/rules/music_mix.gd` (new). Use the smoothed speed behind `src/rules/speed_hearing.gd` (from SURUS-031), so music and hearing move together. World sounds play in `src/hoarder/noise_audio.gd`. The project has no separate audio buses yet, so add one for music and one for the world. The volume setting comes from SURUS-059 or is added there.

**Check it by:** `tests/unit/test_music_mix.gd` (new) with steady, rising and jittery speed. Loudness can be measured by a script, but only a person can judge the result, so ask the owner.

**OPEN:** where the track comes from. Suggested default: simple generated layers first (a low drone, drums, strings), and the owner chooses a composer or a licensed track later.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 One track in at least three layers plays in sync, with layers fading in as speed rises
- [ ] #2 Fades take half a second to a second, and a test shows no flicker at a steady or slightly shaking speed
- [ ] #3 At low speed only the quietest layer plays, and it stays below every noise the player needs, measured in a test
- [ ] #4 World sounds fade as the music grows
- [ ] #5 The track is original or licensed for release, with its source recorded
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
