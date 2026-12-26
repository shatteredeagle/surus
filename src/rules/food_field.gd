class_name FoodField
extends RefCounted
## One drifting cloud of motes. An open mouth takes only what it covers and leaves a gap,
## which fills again slowly.

var center: Vector3
var radius: float
var drift: Vector3
## Where each mote is, from the centre.
var places := PackedVector3Array()
## When each eaten mote is back.
var back_at := PackedFloat32Array()

var _tuning: FoodTuning
var _rng: RandomNumberGenerator


func _init(
	tuning: FoodTuning, p_center: Vector3, p_radius: float, motes: int, rng: RandomNumberGenerator
) -> void:
	_tuning = tuning
	_rng = rng
	center = p_center
	radius = p_radius
	drift = Vector3.FORWARD.rotated(Vector3.UP, rng.randf() * TAU)
	while places.size() < motes:
		var place := Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1), rng.randf_range(-1, 1))
		if place.length_squared() <= 1.0:
			places.append(place * Vector3(1.0, tuning.flatness, 1.0) * radius)
	back_at.resize(motes)


## Drifts, and turns back at the edge of [param limits].
func move(delta: float, limits: AABB) -> void:
	center += drift * _tuning.drift_speed * delta
	for axis: int in [Vector3.AXIS_X, Vector3.AXIS_Z]:
		if center[axis] < limits.position[axis]:
			drift[axis] = absf(drift[axis])
		elif center[axis] > limits.end[axis]:
			drift[axis] = -absf(drift[axis])


## Eats what is within [param reach] of the mouth, and returns which motes went.
func bite(mouth: Vector3, reach: float, now: float) -> PackedInt32Array:
	var eaten := PackedInt32Array()
	var local := mouth - center
	if local.length() > radius + reach:
		return eaten
	for index: int in places.size():
		if back_at[index] <= now and places[index].distance_squared_to(local) <= reach * reach:
			back_at[index] = now + _tuning.recover_seconds * _rng.randf_range(0.6, 1.4)
			eaten.append(index)
	return eaten


func motes_left(now: float) -> int:
	var left := 0
	for time: float in back_at:
		if time <= now:
			left += 1
	return left


## How loud it is, from 0 to 1. The denser, the louder.
func loudness(now: float) -> float:
	var crowd := motes_left(now) / pow(radius, 3.0)
	var densest := _tuning.dense_motes / pow(_tuning.smallest_radius, 3.0)
	return clampf(pow(crowd / densest, 0.5), 0.0, 1.0)
