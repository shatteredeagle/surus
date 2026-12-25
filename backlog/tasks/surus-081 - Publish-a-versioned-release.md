---
id: SURUS-081
title: Publish a versioned release
status: To Do
assignee: []
created_date: '2026-12-25T21:10:49Z'
updated_date: '2026-12-25T22:27:48Z'
field_updated_at:
  content: '2026-12-25T22:27:48.642Z'
labels:
  - release
milestone: m-7
dependencies:
  - SURUS-077
  - SURUS-076
  - SURUS-070
  - SURUS-079
  - SURUS-080
references:
  - 'Design doc section: Lore check and names'
priority: medium
type: task
ordinal: 81000
workflow_history:
  - at: '2026-12-25T21:10:49Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The last step turns a green build into something others can download, install and finish. After this, mistakes are public.

**In scope:** a version number, a release made from a tag, credits, and a last check of names and licences. **Out of scope:** marketing, store pages, and updates after the first release.

**Start here:** the version shown in the game comes from `src/rules/build_info.gd`, set by the export scripts `tools/export_mac.sh` and `tools/export_web.sh`. Add `.github/workflows/release.yml` (new), which runs on a version tag and collects the builds from SURUS-079 and SURUS-080. Credits come from `assets/CREDITS.md` (from SURUS-075) and need a screen in the game. The names chosen in SURUS-071 go in `data/text/names.tres` (from SURUS-042). Some older text is written directly in `src/ui/hud.gd` and must move there too.

**Check it by:** a trial tag that makes a draft release, a script that searches the game, page and files for names on a list, and one new player.

**OPEN:** the first version number, and whether it is free. Suggested default: 1.0.0 as a GitHub release, and ask the owner about price and store. **Needs the owner:** pressing publish. A worker prepares the draft and stops there.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A version tag produces builds for every chosen platform on one draft release page, and the owner publishes it
- [ ] #2 The game, its files and the page show the same version
- [ ] #3 Credits in the game list Godot, add-ons and all outside assets with their licences
- [ ] #4 All player-facing text uses the names from SURUS-071, taken from one file
- [ ] #5 No Dune names, characters or designs appear in the game, page or files, checked by a script and by eye
- [ ] #6 A fresh player can install it and finish a first life
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
