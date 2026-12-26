class_name Swimmer
extends CharacterBody3D
## A creature that swims through sand. The camera and the player's input only need this much.

var controls := SwimControls.new()
var heading := Vector3.FORWARD
## Signed turn speed as a share of the fastest turn, for the camera to lean into.
var turning := 0.0


func speed() -> float:
	return velocity.length()


func depth() -> float:
	return -global_position.y
