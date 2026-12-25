class_name HunterTuning
extends Resource
## Numbers for one kind of hunter.

@export var wander_speed := 3.0
@export var investigate_speed := 7.5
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
@export var dig_loudness := 0.6
## Share of carried water lost when caught.
@export_range(0.0, 1.0) var water_lost := 0.5
