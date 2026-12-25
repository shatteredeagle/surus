---
id: SURUS-021
title: Add placeholder sounds for ping, water, steps and hunter
status: Done
assignee: []
created_date: '2026-12-25T21:10:26Z'
updated_date: '2026-12-25T21:32:59Z'
field_updated_at:
  status: '2026-12-25T21:27:45.934Z'
  content: '2026-12-25T21:32:59.325Z'
labels:
  - audio
  - proposed
milestone: m-1
dependencies:
  - SURUS-018
  - SURUS-015
references:
  - 'Design doc section: Seeing by sound'
modified_files:
  - src/hoarder/placeholder_sounds.gd
  - src/hoarder/noise_audio.gd
priority: medium
type: feature
ordinal: 21000
workflow_history:
  - at: '2026-12-25T21:10:27Z'
    status: To Do
  - at: '2026-12-25T21:27:45Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The design says rich audio does much of the work when the screen is dark, but its prototype list has no audio beyond leaving music out. Judging a sound game in silence would be unfair, so simple placeholder sounds are included. Music stays out.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Ping, draining, footsteps and the hunter each have a distinct sound
- [x] #2 Sounds other than the ping come from their place in the world and are quieter with distance
- [x] #3 All placeholder sounds are original or generated, with no licence to track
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
Four sounds generated from maths, played from their place in the world. Nobody has listened to them yet: this machine has no speakers, so quality is for the owner to judge.
<!-- SECTION:FINAL_SUMMARY:END -->
