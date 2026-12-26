class_name HeavyTurn
extends RefCounted
## Turning with weight. A turn takes time to build and to stop, as with a ship. It is a damped
## spring toward the wanted angle, the usual way to give a turn weight, with a top speed.


## Returns the new turn speed in radians per second. [param gap] is the angle still to go.
## The spring is tuned not to swing past.
static func step(spin: float, gap: float, fastest: float, response: float, delta: float) -> float:
	var wanted := clampf(gap * response * 0.25, -fastest, fastest)
	return wanted + (spin - wanted) * exp(-response * delta)


## Holds a wanted angle within [param lead] of the present one. Without this, a quick mouse
## movement could ask for more than half a turn, and the creature would turn the other way.
static func hold_near(angle: float, wanted: float, lead: float) -> float:
	return angle + clampf(angle_difference(angle, wanted), -lead, lead)
