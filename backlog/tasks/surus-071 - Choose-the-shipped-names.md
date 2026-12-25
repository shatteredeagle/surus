---
id: SURUS-071
title: Choose the shipped names
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:45Z'
updated_date: '2026-12-25T22:28:11Z'
field_updated_at:
  content: '2026-12-25T22:28:11.908Z'
labels:
  - needs-owner
  - decision
  - release
milestone: m-7
dependencies:
  - SURUS-039
references:
  - 'Design doc section: Lore check and names'
priority: medium
type: task
ordinal: 71000
workflow_history:
  - at: '2026-12-25T21:10:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The game must ship with names of its own, because borrowing them from Dune could cause legal trouble. The code uses neutral words (mote, hoarder, leviathan), and only the names the player sees are open.

**What to decide:** a name for the game, the three creatures, the permanent currency and the two kinds of upgrade. Also say what the event at the end of a run is called. Code now says residue and burst. Both were picked by the project as stand-ins, not by you.

**On the table:** Surus as the game's name, or only as a working title. Instincts for upgrades within a life and Memories for permanent ones are proposals.

**A worker can help first:** ask for a list of candidates, with a basic search for games and trademarks that clash. This is not legal advice.

**What hangs on it:** SURUS-075 designs the creatures with these names, and SURUS-081 checks them in the release. The words go into the one text file made in SURUS-042, so choosing late is cheap.

**OPEN:** every name. Default until answered: the neutral code names appear on screen.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Names for the game, three creatures, permanent currency, the end of a run and both upgrade kinds are recorded as a decision
- [ ] #2 A basic search for clashing games and trademarks is noted for each
- [ ] #3 None of the names comes from Dune or its films and games
- [ ] #4 Each name is written exactly as the player should see it, so that a worker can enter it without asking
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 The decision is in the owner's own words and marked accepted with the backlog CLI
- [ ] #2 Every question on this card is answered there
- [ ] #3 decision-002 is updated if the stand-in names change
<!-- DOD:END -->

## Questions & answers

<!-- SECTION:QUESTIONS:BEGIN -->
### Q1

Asked 2026-12-25T21:10:45Z by @claude

> Is Surus the final game name or a working title?

### Q2

Asked 2026-12-25T21:10:45Z by @claude

> What are the names of the three creatures and the permanent currency?

### Q3

Asked 2026-12-25T21:10:46Z by @claude

> Instincts and Memories for the two kinds of upgrade?
<!-- SECTION:QUESTIONS:END -->
