---
id: SURUS-103
title: Make loose tunnels easier to find
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-26T13:50:29Z'
updated_date: '2026-12-26T13:51:12Z'
field_updated_at:
  content: '2026-12-26T13:51:12.266Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-096
priority: medium
type: feature
ordinal: 24990
workflow_history:
  - at: '2026-12-26T13:50:30Z'
    status: In Progress
  - at: '2026-12-26T13:51:12Z'
    checked: {ac: [1, 2, 3], dod: [2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner could not find the loose tunnels, because they looked like plain hollow boxes and nothing told you one was near.

**Behaviour:** the mouths are ringed by leaning slabs, with stone teeth hanging from the roof. The rock is amber, a colour nothing else in the sand uses. When the hoarder is within 32 metres, an open tunnel creaks every 5 seconds, and each creak lights it faintly. Hunters ignore the creak.

**In scope:** shape, colour and creak. **Out of scope:** final art and sound (SURUS-075, SURUS-076), and more tunnels.

**Start here:** `src/hoarder/hazards/loose_tunnel.gd`. Numbers are in `data/hoarder/hazards.tres`, and the creak distance is in the tuning panel (0 turns it off).

**Check it by:** `tests/integration/test_hazards.gd`, and `tools/capture.sh` with `tools/capture/tunnel_look.gd`.

**Practice:** a sound and a light that lead the player to something are common. Letting the obstacle light itself with its own noise is homemade.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The way in and through stays clear of rock, tested
- [x] #2 A near tunnel creaks and lights up faintly, a far one does not, and neither hunters nor the tunnel itself react
- [x] #3 A captured frame shows the tunnel by its creak alone
- [ ] #4 The owner found a tunnel without help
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
The creak was measured from the game's own sound output: at 31 metres it is a little quieter than a hunter digging 20 metres away. Test bots, 8 seeds each, 5 minutes a game: tunnels did not clearly change catches or water, and stuck time barely moved. Also fixed test_player_input and test_touch, which could fail when several physics steps ran before Godot delivered a pressed key; ten of ten failing runs had drawn no frame in between, and ten of ten passed after.
<!-- SECTION:NOTES:END -->
