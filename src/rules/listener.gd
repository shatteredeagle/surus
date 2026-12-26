class_name Listener
extends RefCounted
## What a creature hears with. Eyes and ears both ask it, so that they always agree.


## How much farther than normal it hears noises made by others.
func hearing() -> float:
	return 1.0


## Some noises carry farther to the ear than their reach.
func heard_farther(_kind: NoiseEvent.Kind) -> float:
	return 1.0


## Seconds the light of a ping takes to fade.
func echo_fade() -> float:
	return 4.0


func ping_speed() -> float:
	return 38.0


## Faint light on whatever is near the camera.
func ambient() -> float:
	return 0.0


## How far away the pings of others can be seen, as a multiple of their reach. Zero means
## that distance does not matter.
func far_pings() -> float:
	return 0.0


## Metres in one unit of this creature's world.
func unit() -> float:
	return 1.0
