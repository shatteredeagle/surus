class_name LeviathanTuning
extends SwimTuning
## Every number that shapes how the leviathan moves. One unit is about ten metres here.

@export_group("Weight")
@export var top_speed := 26.0
## How fast a turn builds and stops. Lower feels heavier.
@export var turn_response := 2.5
## How far ahead of its heading the player can aim, in degrees.
@export var aim_lead := 80.0
## Below this share of top speed it turns more slowly.
@export var full_turn_speed := 0.4
## Share of the turn rate left when it is not moving, so that it can leave a wall.
@export var still_turn := 0.25

@export_group("Body")
@export var body_length := 60.0

@export_group("Gray box")
## Faint light on everything near. It stands in until sound lights this world.
@export var ambient_brightness := 0.3


func turn_share(speed: float) -> float:
	return clampf(speed / maxf(top_speed * full_turn_speed, 0.01), still_turn, 1.0)
