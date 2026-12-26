class_name SwimTuning
extends Resource
## The numbers every creature that swims through sand shares: how it moves, how the player
## steers it, and how the camera follows. Each creature has its own data file.

@export_group("Movement")
## How fast speed builds, and how fast it is lost without thrust.
@export var response := 2.2
@export var coast := 0.9
## How fast sideways drift is lost.
@export var grip := 2.6
## Fastest turn, in degrees per second.
@export var turn_rate := 170.0
@export var pitch_limit := 75.0

@export_group("Steering")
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
## How far the camera turns from where the creature points toward where the player aims,
## from 0 to 1.
@export var camera_lead := 0.0
## Share of the height the camera keeps when rock pushes it close, so that a large body does
## not fill the view.
@export var camera_height_kept := 0.0
## How far past the creature the camera looks.
@export var camera_look_ahead := 6.0
## Room the camera keeps from rock, and from the surface above.
@export var camera_probe := 0.35
@export var camera_below_surface := 0.5
## Nothing farther than this is drawn.
@export var camera_far := 260.0
