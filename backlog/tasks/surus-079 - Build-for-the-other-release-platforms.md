---
id: SURUS-079
title: Build for the other release platforms
status: To Do
assignee: []
created_date: '2026-12-25T21:10:48Z'
updated_date: '2026-12-25T22:27:48Z'
field_updated_at:
  content: '2026-12-25T22:27:48.343Z'
labels:
  - release
milestone: m-7
dependencies:
  - SURUS-078
references:
  - 'Design doc section: Open questions'
priority: medium
type: chore
ordinal: 79000
workflow_history:
  - at: '2026-12-25T21:10:48Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Players on other machines need builds that are as trustworthy as the Mac one. Building every platform from the same commit, each time, keeps them honest and shows breakage early.

**In scope:** export presets, build scripts and GitHub jobs for each platform chosen in SURUS-078, and a first start on real hardware. **Out of scope:** Mac signing (SURUS-080), the release page (SURUS-081), store pages.

**Start here:** `export_presets.cfg` has presets for Mac and browser. Copy the pattern of `tools/export_web.sh` and `tools/export_mac.sh`, which also catch Godot's export errors. `tools/install_godot.sh` unpacks only some export templates, so add the new ones. The jobs are in `.github/workflows/ci.yml` and `.github/workflows/mac.yml`. If the decision is Mac only, archive this card.

**Check it by:** each script on a Linux machine, a started build in a virtual machine or container where possible, and then a person on real hardware.

**OPEN:** should every push build every platform? The Mac job is off by the owner's wish and starts only by hand. Suggested default: extra platforms also start by hand, and always for a version tag. **Unsigned Windows builds** show a warning. Note it, and ask the owner before buying anything.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Each chosen platform builds on GitHub from the same commit as the Mac app
- [ ] #2 The file name and the running game show that commit on every platform
- [ ] #3 A job fails when Godot prints an export error or a file is missing
- [ ] #4 A person has started each build on real hardware, steered, heard sound and saved, and the result is noted
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->
