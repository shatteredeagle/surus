---
id: SURUS-023
title: Play the prototype and decide pass or fail
status: To Do
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:27Z'
updated_date: '2026-12-25T22:18:27Z'
field_updated_at:
  content: '2026-12-25T22:18:27.553Z'
labels:
  - needs-owner
milestone: m-1
dependencies:
  - SURUS-022
  - SURUS-007
  - SURUS-082
  - SURUS-084
references:
  - 'Design doc section: First prototype'
documentation:
  - doc-3
priority: high
type: task
ordinal: 23000
workflow_history:
  - at: '2026-12-25T21:10:27Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner decides here whether the core idea works. Every later card depends on this one. If it fails, new cards change the movement or the view before anything else is built.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 You can tell up from down and find your way back to a place you have been
- [ ] #2 Finding water by sound is still interesting after ten minutes
- [ ] #3 It holds 60 frames per second on the MacBook
- [ ] #4 Someone who has not read the design doc understands what an echo is without being told
- [ ] #5 The verdict, play notes and copied slider values are recorded on this card
<!-- AC:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: @claude
created: 2026-12-25T21:27:46Z

---

Watch for these while playing:
- Looking steeply down in the dark gives no sense of up.
- A perfect scripted player reached about 3.9 times the hearing range after ten minutes, which covers most of the map. Upgrades may be too strong or too cheap.
- Sounds have never been listened to.
- Frame rate has only been seen on software rendering, so 60 on the MacBook is untested.

---

author: @claude
created: 2026-12-25T21:49:59Z

---

Early feedback on build b51495d, not the verdict: burrowing feels good. A trackpad works but is not ideal, so controller support was added (SURUS-082). No tuning values yet.

---

author: @claude
created: 2026-12-25T21:52:48Z

---

More early feedback on build b51495d, not the verdict:
- Too easy: the hunter can be escaped almost at once, even at the start, and all the water was easy to find and collect without upgrades.
- Worth keeping: objects stay unseen until pinged, and from below they show dark against the bright sand as they pass over (unplanned, but liked).

---
<!-- COMMENTS:END -->
