class_name HoarderTuning
extends Resource
## Every number that shapes how the hoarder phase feels. The live sliders edit a copy.

@export_group("Movement")
@export var burrow_speed := 9.0
@export var response := 2.2
@export var coast := 0.9
@export var grip := 2.6
## Fastest turn, in degrees per second.
@export var turn_rate := 170.0
@export var pitch_limit := 75.0
@export var mouse_sensitivity := 0.12
## Turn speed with the stick pushed all the way, in degrees per second. Keep it below
## turn_rate, or the wanted heading runs ahead of the creature.
@export var stick_turn_rate := 150.0
## Above 1, small stick movements aim more finely.
@export var stick_curve := 1.6
## Pull back to climb, as in many flying games.
@export var invert_pitch := false

@export_group("Camera")
@export var camera_distance := 7.0
@export var camera_height := 2.6
@export var camera_follow := 7.0
@export var bank_degrees := 14.0

@export_group("Sound sense")
## How far a ping reaches, in metres. Also scales how far other noises are heard.
@export var hearing_range := 30.0
## Seconds an echo takes to fade. Zero means it never fades.
@export var echo_fade := 4.0
@export var ping_speed := 38.0
@export var ping_cooldown := 0.7
@export var ping_loudness := 1.0
@export var ambient_brightness := 0.02

@export_group("Water")
@export var pocket_count := 12
@export var pocket_water := 12.0
@export var drain_per_second := 5.0
@export var drain_reach := 14.0
@export var drain_loudness := 0.35
