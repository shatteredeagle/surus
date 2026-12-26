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

@export_group("Dash")
## Speed of a dash, as a multiple of full burrowing speed.
@export var dash_speed := 2.0
@export var dash_seconds := 0.35
@export var dash_wait := 2.0
@export var dash_loudness := 1.0
@export var dash_reach := 30.0

@export_group("Burrowing noise")
## Below this share of full speed, burrowing is silent.
@export var burrow_quiet_share := 0.5
@export var burrow_loudness := 0.4
## How far burrowing at full speed is heard, in metres.
@export var burrow_reach := 18.0
@export var burrow_noise_interval := 0.35

@export_group("Hunter ripples")
## How far the loudest hunter's ripple spreads, in metres.
## How much farther the hunter's digging is heard than seen. It has to be heard wherever a
## ping can show it.
@export var dig_heard_farther := 2.0
@export var ring_reach := 12.0
@export var ring_speed := 12.0
@export var ring_fade := 1.5
@export var ring_brightness := 0.8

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

@export_group("Glow")
## How far off water glows with the first level of the upgrade.
@export var glow_range := 24.0
@export var glow_brightness := 0.12
## For comparing: glows without the upgrade.
@export var glow_always := false
## Hunters glow too, whenever water does.
@export var glow_hunters := false
