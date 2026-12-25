---
id: SURUS-088
title: Let quiet hunters go dark
status: In Progress
assignee:
  - '@claude'
created_date: '2026-12-25T22:38:14Z'
updated_date: '2026-12-25T23:45:28Z'
field_updated_at:
  status: '2026-12-25T22:42:41.508Z'
  assignee: '2026-12-25T22:42:41.508Z'
  labels: '2026-12-25T22:38:27.104Z'
  content: '2026-12-25T23:45:28.811Z'
labels:
  - hoarder
  - homemade
milestone: m-1
dependencies:
  - SURUS-018
  - SURUS-086
priority: high
type: feature
ordinal: 24800
workflow_history:
  - at: '2026-12-25T22:38:15Z'
    status: To Do
  - at: '2026-12-25T22:42:41Z'
    from: To Do
    status: In Progress
  - at: '2026-12-25T22:54:16Z'
    checked: {ac: [1, 2, 3, 4, 5]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Silence should feel safe without being safe. The owner wants quiet to lull the player into a false sense of security, until a dash lights the hunters up again, possibly right next to them.

**Behaviour:** hunters are hard to see unless they are moving. When you have made no noise for a while they settle and go completely dark, unless you are right on top of them. When you are loud again they move, make noise, and light up.

**Settled by the owner:** a ping still shows a hunter that is keeping still, but only faintly. Getting caught should feel like your own mistake, not bad luck.

**In scope:** a resting state for the hunter, and how brightly it shows. **Out of scope:** the dash (SURUS-086) and ripples (SURUS-087).

**Start here:** `src/rules/hunter_brain.gd` has no resting state: with nothing to hear, the hunter wanders and never stops. `src/hoarder/hunter.gd` makes a digging noise about once a second even then, which is what lights it up. Its extra brightness under a ping is set there too.

**Check it by:** unit tests for the resting state, `tools/soak.sh`, and `tools/capture.sh` frames of a resting hunter near, far, and under a ping.

**Practice:** enemies that show only when they make noise are established: search excerpts from reviews of Stifled describe it. No source was found for hunters that go dark because the player is quiet, so treat that link as homemade.

**OPEN, values to tune:** how long "a while" is, how close "right on top of them" is, and how faint a resting hunter is under a ping. Suggested start: 8 seconds, 5 metres (the distance at which it feels you today), and a quarter of its normal brightness.
**OPEN:** does a resting hunter still catch you if you bump into it? Suggested default: yes.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 After the player has been quiet for a set time, a hunter with nothing to chase stops, makes no noise and goes completely dark, checked in tests
- [x] #2 Within a set short distance, a resting hunter can be seen without a ping
- [x] #3 A ping shows a resting hunter clearly fainter than a moving one, but still visible in captured frames
- [x] #4 A loud noise it can hear, such as a dash, makes it move and light up again
- [x] #5 The quiet time, the short distance and the faintness are in the data file and on sliders in the tuning panel
- [ ] #6 The owner has played it and said whether being caught feels fair
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 tools/check.sh passes locally (format, lint, import, full GUT suite) and CI is green on the pushed commit
- [ ] #2 Game rules live in node-free scripts under src/rules with GUT tests; tunable numbers live in data files, not code
- [ ] #3 Anything visible was run and looked at (tools/capture.sh or a real play session), not only tested headless
- [ ] #4 Techniques were checked against established practice; anything homemade is named in the notes and labelled homemade
- [ ] #5 Code and player-facing text use original names only (mote, hoarder, leviathan), no Dune names
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Dependencies checked against the code: the hunter (018), the play verdict (024) and the dash (086), which wakes the hunters. It does not need the ripples (087), but both change how a hunter is drawn, so do not build them at the same time.

The owner approved building this before the play verdict on SURUS-023, so that the test build includes it. It no longer waits for SURUS-024.

Checked with tools/check.sh (74 tests), captures from tools/capture/hunter_ripples.gd and the browser build. Rests after 8 s without any sound from the hoarder, near or far. Under a ping it shows at a quarter of its brightness, then wakes 1.2 s later. Seen in the dark within 5 m. While resting it feels only 2.5 m, half as far as when awake, so the player can see it first. Still open: the owner plays it.

Owner's first play: likes that it is dark at first and that you hear it before it lights up. The owner also found that a patrolling hunter could be seen but not heard. Cause, measured from the real sound output: digging went silent somewhere between 16 and 20 metres from the hoarder, because the ear is at the camera 7 metres behind, while a ping shows the hunter at 30 metres. On patrol it was also 8 dB quieter and mostly too low for laptop speakers. Fixed: it is heard twice as far as its own ripples are seen (slider), fades more slowly, and has a higher scrape. Measured in the browser build in Chromium: patrol is heard at 4, 12, 20 and 30 metres, and nothing at 60. Not tried in Firefox or on a Mac. Sound walls now muffle what the player hears too, which they did not before.
<!-- SECTION:NOTES:END -->
