---
id: SURUS-023
title: Play the prototype and decide pass or fail
status: Done
assignee:
  - '@owner'
created_date: '2026-12-25T21:10:27Z'
updated_date: '2026-12-26T14:44:19Z'
field_updated_at:
  content: '2026-12-26T14:44:19.191Z'
  status: '2026-12-26T14:44:19.191Z'
labels:
  - needs-owner
milestone: m-1
dependencies:
  - SURUS-022
  - SURUS-082
  - SURUS-084
  - SURUS-085
  - SURUS-086
  - SURUS-087
  - SURUS-088
  - SURUS-089
  - SURUS-093
  - SURUS-094
  - SURUS-095
  - SURUS-096
  - SURUS-097
  - SURUS-098
  - SURUS-099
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
  - at: '2026-12-26T14:44:19Z'
    from: To Do
    status: Done
    checked: {ac: [5], dod: [2, 4]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner decides here whether the core idea works: does moving through dark sand by sound feel good for ten minutes? Every later card waits for this answer. If it fails, new cards change the movement or the view before anything else is built.

**How to play it:** doc-3 has the browser link, the Mac build steps, the controls and how to send values back. Play at least one unbroken ten minutes. Then let someone who knows nothing about the game try it, without explaining anything.

**What to answer:** pass or fail. Early feedback in the comments is not the verdict. Please settle these too, because SURUS-024 builds on them:
- Is it too easy? Is the hunter too easy to escape, and the water too easy to find?
- Do you still know which way is up when you look steeply down?
- Are the upgrades too strong? Late upgrades can hear across most of the map.
- Keep, change or drop the rippling ceiling.

**OPEN:** which build counts for the frame rate. Suggested default: the Mac app, because the browser uses a simpler renderer. The tuning panel shows the frame rate in both.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 You can tell up from down and find your way back to a place you have been
- [ ] #2 Finding water by sound is still interesting after ten minutes
- [ ] #3 It holds 60 frames per second on the MacBook
- [ ] #4 Someone who has not read the design doc understands what an echo is without being told
- [x] #5 The verdict, play notes and copied slider values are recorded on this card
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Every criterion was judged by playing, not from captures or tests
- [x] #2 Copied tuning values are on this card, or a note says the defaults were kept
- [ ] #3 Each problem is written as its own line, so that SURUS-024 can turn it into a card
- [x] #4 The verdict is pass or fail, in the owner's own words, with the build commit it applies to
<!-- DOD:END -->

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

author: @claude
created: 2026-12-25T22:30:46Z

---

The owner's idea for the hunter being too easy to outrun is on SURUS-085: its speed follows how much noise you made recently, on a smooth gradient. The owner also asked whether listening mode has a point. In the prototype it does not help the player: it turns pings off and clears echoes, and noisy things light up the same way in both modes. It is there to try the leviathan's sense early.

---

author: @claude
created: 2026-12-26T14:44:19Z

---

Verdict from the owner on December 26, 2026: "It's a pass". The public build at that time was 36b29d6, whose game code is that of 81ea423. No slider values were sent, so the defaults were kept. The owner did not report separately on finding the way, water after ten minutes, the frame rate on the MacBook, or a new player trying it, so those criteria stay unchecked.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
Passed by the owner. Still never reported: frame rate on the MacBook and on a phone, and whether a new player understands an echo.
<!-- SECTION:FINAL_SUMMARY:END -->
