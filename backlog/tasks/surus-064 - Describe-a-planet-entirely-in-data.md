---
id: SURUS-064
title: Describe a planet entirely in data
status: To Do
assignee: []
created_date: '2026-12-25T21:10:42Z'
updated_date: '2026-12-25T22:27:45Z'
field_updated_at:
  content: '2026-12-25T22:27:45.796Z'
labels:
  - planets
  - rules
milestone: m-6
dependencies:
  - SURUS-063
references:
  - 'Design doc section: Planets'
priority: high
type: feature
ordinal: 64000
workflow_history:
  - at: '2026-12-25T21:10:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Each planet replays the same three acts but must feel different. If a planet is a data file, new ones are mostly new files and not new code. This is proposed.

**In scope:** a planet description, the present desert moved into it, and a check at start. **Out of scope:** a real second planet (SURUS-068), the visible change to desert (SURUS-066), travel (SURUS-067).

**Start here:** `src/rules/planet_def.gd` (new) as a typed Resource, and `data/planets/first_desert.tres` (new). Each phase gets a hazard, food and water level and a threat list, and the planet gets one special rule. The levels scale the existing numbers in `data/hoarder/tuning.tres`, `data/hoarder/hunter.tres` and the mote and leviathan data. The layout seed and areas are constants in `src/hoarder/hoarder_world.gd` and need to come from the planet.

**Check it by:** `tests/unit/test_planet_def.gd` (new), soak results on the first planet before and after, and captures with a changed second file.

**OPEN:** how a special rule is written. Suggested default: the planet names one rule from a small list in code. A new rule is new code, and everything else is data.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The current desert is described by one planet file, and soak results before and after are the same
- [ ] #2 A second, test-only file with changed levels alters all three phases without code changes
- [ ] #3 Each phase takes its threat list from the planet
- [ ] #4 A missing value, an unknown threat or an unknown rule is reported at start with the file and field name, checked in a test
- [ ] #5 Every file in the planets folder is checked by `tools/check.sh`
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
