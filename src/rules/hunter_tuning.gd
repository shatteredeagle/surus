class_name HunterTuning
extends Resource
## Numbers for one kind of hunter.

@export var wander_speed := 3.0
## Chasing speed after silence. It rises smoothly to chase_fastest with recent noise.
@export var investigate_speed := 7.0
@export var chase_fastest := 11.0
## Seconds for the recent noise to drain almost completely.
@export var noise_fade := 6.0
## 1 rises evenly. Above 1, only a lot of noise makes it fast.
@export var noise_curve := 1.0
@export var lunge_speed := 11.0
## The hunter feels a hoarder this close without hearing it.
@export var touch_range := 5.0
@export var catch_range := 1.8
## How far around the heard place it searches, and for how long.
@export var search_radius := 6.0
@export var search_seconds := 6.0
@export var back_off_seconds := 6.0
## Seconds for its interest in an old noise to halve.
@export var interest_half_life := 2.0
## Longest time it chases one noise before giving up, in case it cannot get there.
@export var patience_seconds := 14.0
@export var dig_interval := 0.9
@export var dig_reach := 26.0
## How loud digging is at wandering speed. It rises to 1 at the fastest chase.
@export var dig_loudness := 0.4
## Seconds without a sound from the hoarder before it settles and goes dark.
@export var rest_after := 8.0
## A resting hunter shows without a ping when the hoarder is this close.
@export var rest_show_range := 5.0
## A resting hunter feels only this far, so it can be seen before it can feel.
@export var rest_touch_range := 2.5
## How brightly a ping shows a resting hunter, next to a moving one.
@export_range(0.0, 1.0) var rest_faintness := 0.25
## Seconds between hearing something and moving.
@export var wake_seconds := 1.2
## Share of carried water lost when caught.
@export_range(0.0, 1.0) var water_lost := 0.5
