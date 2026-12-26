class_name NoiseEvent
extends RefCounted
## One noise, frozen at the moment it was made. It stores where the maker was and an ID,
## never the maker itself, so nobody can read a live position through a noise.

enum Kind {
	PING,
	DIG,
	DRAIN,
	FOOTSTEP,
	BURROW,
	DASH,
	RING,
	ECHO,
	RUMBLE,
	CREAK,
	HUM,
	CALL,
	MACHINE,
	SWIM,
	GULP
}

var kind: Kind
var position: Vector3
## Distance in metres at which the noise can no longer be heard.
var reach: float
## Loudness at the source, from 0 to 1.
var loudness: float
var maker_id: int


func _init(
	p_kind: Kind, p_position: Vector3, p_reach: float, p_loudness: float, p_maker_id: int = 0
) -> void:
	kind = p_kind
	position = p_position
	reach = p_reach
	loudness = p_loudness
	maker_id = p_maker_id


## How loud this noise is at a place: full at the source, zero at the edge of its reach.
## [param hearing] scales the reach for listeners with better ears.
func loudness_at(place: Vector3, hearing: float = 1.0) -> float:
	var limit := reach * hearing
	if limit <= 0.0:
		return 0.0
	return loudness * clampf(1.0 - position.distance_to(place) / limit, 0.0, 1.0)
