class_name BotMemory
extends RefCounted
## What a test player believes is out there. It holds only what a ping showed or a hunter's
## sound gave away. Water and ghosts look the same here, because they do on screen.

const SAME_PLACE := 2.0

var water: Array[Vector3] = []
var ringing: Array[Vector3] = []

var _hunter_at := Vector3.ZERO
var _hunter_age := INF


func see_water(place: Vector3) -> void:
	_add(water, place)


func see_ringing(place: Vector3) -> void:
	_add(ringing, place)


func forget_water(place: Vector3) -> void:
	water = water.filter(func(known: Vector3) -> bool: return known.distance_to(place) > SAME_PLACE)


func notice_hunter(place: Vector3) -> void:
	_hunter_at = place
	_hunter_age = 0.0


func tick(delta: float) -> void:
	_hunter_age += delta


func hunter_place() -> Vector3:
	return _hunter_at


## True if a hunter was noticed that close within the last few seconds.
func is_hunter_near(place: Vector3, near: float) -> bool:
	return _hunter_age < 3.0 and _hunter_at.distance_to(place) < near


## The nearest water it knows about, or null.
func nearest_water(place: Vector3) -> Variant:
	var best: Variant = null
	for known: Vector3 in water:
		if best == null or known.distance_to(place) < (best as Vector3).distance_to(place):
			best = known
	return best


## Bends a way around ringing sand it knows about.
func around_ringing(place: Vector3, way: Vector3, radius: float) -> Vector3:
	var ahead := way.normalized()
	for patch: Vector3 in ringing:
		var gap := patch - place
		var along := gap.dot(ahead)
		var side := gap - ahead * along
		if along > 0.0 and along < radius + 10.0 and side.length() < radius + 1.5:
			var away := -side
			if away.length() < 0.1:
				away = ahead.cross(Vector3.UP)
			return (ahead + away.normalized() * 1.5).normalized() * way.length()
	return way


func _add(places: Array[Vector3], place: Vector3) -> void:
	for known: Vector3 in places:
		if known.distance_to(place) < SAME_PLACE:
			return
	places.append(place)
