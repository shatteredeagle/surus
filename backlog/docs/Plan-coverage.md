---
id: doc-002
title: Plan coverage
created_date: '2026-12-25T21:11:22Z'
---
How the design doc maps to cards. Update it when a section gains or loses cards.

## Milestones in build order

1. **Foundations** (8 cards): A repo any worker can build, test and look at, with a Mac build on every push.
2. **Prototype: burrowing by sound** (38 cards): One gray-box hoarder scene that answers: does moving through dark sand by sound feel good for ten minutes? Nothing after this milestone starts until the owner has played it. If it fails, change the movement or the view first.
3. **Leviathan: feast and starve** (15 cards): The payoff phase: huge momentum, filter feeding, a hunger clock and listening. Ends when the player chooses to burst, or when the food runs out.
4. **Burst payout and prestige** (6 cards): The run-end burst pays the permanent currency, which makes the small upgrades better and unlocks automation.
5. **Mote: calm drift** (6 cards): Parked by the owner on December 26, 2026. Do not build. It was the opening phase: drift, absorb, join, avoid. Look at it again after SURUS-063.
6. **One whole life** (15 cards): The two phases, short hoarder runs and one long leviathan run, joined into one repeating life that gets faster, with menus, saving and sound.
7. **Planets** (7 cards): Each planet replays the same three acts but feels fundamentally different. Planets come last in the build order.
8. **Look, sound and release** (12 cards): Final art direction, original creatures, names, performance and shippable builds.

The order follows the design doc: prototype, then the leviathan with its hunger clock, then the payout, then one whole life, with planets last. The mote phase is parked (decision-007).

## Design doc sections and their cards

| Section | Cards |
| --- | --- |
| Whole document | SURUS-001 Track the whole plan in Backlog.md |
| Engine | SURUS-002 Create a typed Godot 4.8 project that runs, SURUS-004 Check format, lint and tests with one script, SURUS-005 Run the checks on GitHub for every push, SURUS-006 Build a Mac app on GitHub for every push, SURUS-007 Write the guide for pulling and running Mac builds, SURUS-008 Capture frames so workers can see the game, SURUS-080 Sign and notarise the Mac app |
| Add-ons | SURUS-003 Run automated tests with GUT from the command line |
| First prototype | SURUS-009 Steer the hoarder freely in 3D with momentum, SURUS-011 Build a gray-box underground with rock and landmarks, SURUS-014 Add a listen-only switch, SURUS-016 Make the sand bulge as the hoarder nears the surface, SURUS-017 Place water pockets to find and drain, SURUS-020 Tune the feel with live sliders, SURUS-022 Prove the prototype survives ten minutes of play, SURUS-023 Play the prototype and decide pass or fail, SURUS-024 Turn the playtest results into defaults and cards, SURUS-057 Teach each sense without text, SURUS-059 Add main menu, pause and settings, SURUS-077 Hold 60 frames per second at release quality |
| What the player sees | SURUS-010 Follow the hoarder with a camera that levels itself, SURUS-015 Show the surface as a faint rippling ceiling |
| Seeing by sound | SURUS-012 Send every sound through one noise system, SURUS-013 Light up shapes with a ping that fades, SURUS-021 Add placeholder sounds for ping, water, steps and hunter, SURUS-025 Decide what lights up the leviathan's world, SURUS-030 See the world by listening, SURUS-031 Make speed cost hearing, SURUS-032 Let distant hoarder pings light the desert, SURUS-033 Show the ground nearby through the leviathan's own rumble, SURUS-044 Leave a ghost trail where a noise-maker went, SURUS-047 Sense by touch with a soft glow, SURUS-061 Make sound and colour readable for everyone, SURUS-076 Design the final soundscape |
| The three phases | SURUS-018 Add one hunter that reacts to noise, SURUS-026 Write the hunger clock rules, SURUS-028 Filter feed through drifting mote fields, SURUS-029 Let the leviathan grow at a price, SURUS-034 Make water dangerous to the leviathan, SURUS-036 Make people and machines flee or get swallowed, SURUS-038 End the life with a burst, by choice or by hunger, SURUS-039 Play the leviathan phase and give a verdict, SURUS-046 Drift through sand as a mote, SURUS-048 Absorb traces and join with other motes, SURUS-049 Add things to avoid in the drift, SURUS-051 Play the mote phase and give a verdict, SURUS-053 Let other hoarders follow as a swarm, SURUS-055 Merge the hoarders into the leviathan, SURUS-056 Add desert animals and settlement children as hunters |
| Upgrades and prestige | SURUS-019 Buy three upgrades priced from a data file, SURUS-037 Add the leviathan's own upgrades, SURUS-040 Pay out permanent currency from the life just lived, SURUS-041 Reset phase upgrades between lives and keep permanent ones, SURUS-042 Spend permanent currency between lives, SURUS-043 Unlock an auto-buyer for small upgrades, SURUS-050 Add the mote's own upgrades, SURUS-054 Complete the hoarder's upgrades |
| Sand, view and graphics | SURUS-027 Move a huge leviathan with momentum and wide turns, SURUS-072 Give the underground its final look |
| How to represent the sand | SURUS-035 Break through bright dunes, SURUS-074 Leave trails and collapses in the dunes |
| Open questions | SURUS-045 Save and load progress, SURUS-058 Tune how lives get faster with a simulation, SURUS-060 Support remapped controls and gamepads everywhere, SURUS-065 Decide the planet tier's currency and upgrades, SURUS-078 Decide release platforms, SURUS-079 Build for the other release platforms |
| The loop | SURUS-052 Join the hoarder and leviathan into one life, SURUS-063 Play three lives in a row and give a verdict |
| Reactive music | SURUS-062 Make the music swell with speed |
| Planets | SURUS-064 Describe a planet entirely in data, SURUS-066 Show the planet changing between lives, SURUS-067 Leave a finished planet for a new one, SURUS-068 Build a second planet that feels different, SURUS-069 Build the planet where the leviathan is hunted, SURUS-070 Play all planets and give a verdict |
| Lore check and names | SURUS-071 Choose the shipped names, SURUS-075 Design original creatures, SURUS-081 Publish a versioned release |
| Checked against established practice | SURUS-073 Shade the dunes like real sand |
| Play feedback, not in the design | SURUS-082 Make the prototype fully playable on a controller, SURUS-083 Try an upgrade that makes water and hunters glow faintly, SURUS-084 Play the prototype in a browser, SURUS-085 Make the hunter faster the more noise you make, SURUS-086 Add a dash that is fast and loud, SURUS-087 Show hunter noise as ripples that paint the area around it, SURUS-088 Let quiet hunters go dark, SURUS-089 Hide patches of sand that ring out when touched, SURUS-090 Let settlement children drop nets into the sand, SURUS-091 Decide how a run ends and what follows, SURUS-092 Show more dark shapes against the bright sand, SURUS-093 Divide the sand with walls that pings cannot pass, SURUS-094 Add clay sand that soaks up sound, SURUS-095 Add sand currents that carry you, SURUS-096 Add tunnels that collapse when it gets loud, SURUS-097 Add rock shelves that echo too loudly, SURUS-098 Add Sereth pockets that throw ghost echoes, SURUS-099 Show which sand you are in at the edge of the screen, SURUS-100 Let test bots play many games and compare the hazards, SURUS-101 Decide whether Claude should also play by looking at the screen, SURUS-102 Add on-screen sticks and buttons for phones, SURUS-103 Make loose tunnels easier to find, SURUS-104 End a hoarder run when its energy runs out, SURUS-105 Choose upgrades on a screen between hoarder runs, SURUS-106 Let the last burst shape the next life, SURUS-107 Let the hoarder survive a catch without losing water |

## Added by Claude, not in the design doc

Placeholder sounds in the prototype, accessibility, input remapping, menus, save format safety, the pacing simulation, and notarised Mac builds.

## Left out on purpose

- Hunting by rhythm and vibration: the owner moved away from it.
- Simulating grains: ruled out by the owner.
- Voxel tunnels: only if lasting tunnels become part of play.
- Phantom Camera, LimboAI, FMOD, Steam Audio, SpeedTree and big-number add-ons: added only when a card shows a real need.
- Ideas found only in the lore research (thumping as a lure, a deep listening layer, hoarders walling off water, a sleep between runs): not in the design doc, so no cards until the owner asks.
