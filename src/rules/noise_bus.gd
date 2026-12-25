class_name NoiseBus
extends RefCounted
## The one path every noise takes. The phase scene owns a bus and hands it to whatever makes
## or hears noise.

signal noise_made(noise: NoiseEvent)

## Asked for the share of a noise that gets from one place to another. Unset means all of it.
var passage := Callable()
## Asked how far a noise made at a place carries, as a share of normal. Unset means all of it.
var muffling := Callable()


func make(
	kind: NoiseEvent.Kind, position: Vector3, reach: float, loudness: float, maker_id: int = 0
) -> void:
	var carried := reach
	if muffling.is_valid():
		carried *= muffling.call(position) as float
	noise_made.emit(NoiseEvent.new(kind, position, carried, loudness, maker_id))


## How loud a noise is at a place, after anything in between has taken its share.
func loudness_at(noise: NoiseEvent, place: Vector3, hearing: float = 1.0) -> float:
	var loudness := noise.loudness_at(place, hearing)
	if loudness > 0.0 and passage.is_valid():
		loudness *= passage.call(noise.position, place) as float
	return loudness
