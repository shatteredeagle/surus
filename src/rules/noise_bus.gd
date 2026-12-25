class_name NoiseBus
extends RefCounted
## The one path every noise takes. The phase scene owns a bus and hands it to whatever makes
## or hears noise.

signal noise_made(noise: NoiseEvent)


func make(
	kind: NoiseEvent.Kind, position: Vector3, reach: float, loudness: float, maker_id: int = 0
) -> void:
	noise_made.emit(NoiseEvent.new(kind, position, reach, loudness, maker_id))
