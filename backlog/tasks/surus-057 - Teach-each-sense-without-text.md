---
id: SURUS-057
title: Teach each sense without text
status: To Do
assignee: []
created_date: '2026-12-25T21:10:40Z'
updated_date: '2026-12-25T22:27:44Z'
field_updated_at:
  content: '2026-12-25T22:27:44.748Z'
labels:
  - ui
milestone: m-5
dependencies:
  - SURUS-055
  - SURUS-056
references:
  - 'Design doc section: First prototype'
priority: medium
type: feature
ordinal: 57000
workflow_history:
  - at: '2026-12-25T21:10:40Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A new player should understand touch, ping and listening by using them, not by reading. The prototype already had to pass this test for echoes.

**Behaviour:** each phase opens with a short, safe moment that can only be passed by using its sense. In the first life, nothing hunts you until you have used it. Later lives skip it.

**In scope:** three opening moments. Naming a button is allowed, but explaining a sense is not. **Out of scope:** menus (SURUS-059), longer tutorials, and pointers to goals.

**Start here:** `src/hoarder/hoarder_world.gd` for the hoarder's start, and the phase scenes from SURUS-027 and SURUS-046. Hints for buttons are in `src/ui/input_hints.gd`. Whether a moment was seen is saved with `src/rules/progress.gd` (from SURUS-041).

**Check it by:** an integration test that threats wait for the first use, captures of each opening, and then real people.

**Needs the owner:** finding two people who have not seen the game. Ask on this card, with the build link and three short questions to put to them afterwards. Leave that criterion open until then.

**OPEN:** the three moments. Suggested default: a single warm trace just within touch, a dark hollow with water close by, and one loud food field in total darkness.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each phase opens with a safe moment that cannot be passed without using its sense
- [ ] #2 No text explains a sense, and hints only name buttons
- [ ] #3 The openings are skipped once they have been passed, in every later life
- [ ] #4 Two people who have not seen the game finish a first life without help, and what confused them is noted
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
