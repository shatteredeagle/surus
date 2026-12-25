class_name BurrowMotion
extends RefCounted
## How a creature moves through sand: it pushes along its heading, and sand slowly
## straightens out any sideways drift. All decay is exponential, so the result does not
## depend on the frame rate.


## Returns the velocity after [param delta] seconds.
## [param thrust] runs from 0 to 1. [param response] is how fast speed builds, [param coast]
## how fast it is lost without thrust, and [param grip] how fast sideways drift is lost.
static func step_velocity(
	velocity: Vector3,
	heading: Vector3,
	thrust: float,
	top_speed: float,
	response: float,
	coast: float,
	grip: float,
	delta: float
) -> Vector3:
	var along := velocity.dot(heading)
	var sideways := velocity - heading * along
	var target := top_speed * clampf(thrust, 0.0, 1.0)
	var rate := response if thrust > 0.01 else coast
	along = target + (along - target) * exp(-rate * delta)
	return heading * along + sideways * exp(-grip * delta)


## Unit vector for a heading given as yaw and pitch in radians. Zero looks along -Z.
static func heading_from(yaw: float, pitch: float) -> Vector3:
	return Vector3(-sin(yaw) * cos(pitch), sin(pitch), -cos(yaw) * cos(pitch))


## Moves an angle toward a wanted angle by at most [param max_step], the short way round.
static func turn_toward(angle: float, wanted: float, max_step: float) -> float:
	return angle + clampf(angle_difference(angle, wanted), -max_step, max_step)
