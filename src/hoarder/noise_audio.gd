class_name NoiseAudio
extends Node3D
## Plays every noise from the place it was made. A fixed pool of players keeps it cheap.

const VOICES := 14
const BUS_VOLUME_DB: Dictionary[NoiseEvent.Kind, float] = {
	NoiseEvent.Kind.PING: -8.0,
	NoiseEvent.Kind.DIG: 0.0,
	NoiseEvent.Kind.DRAIN: -10.0,
	NoiseEvent.Kind.FOOTSTEP: 0.0,
	NoiseEvent.Kind.BURROW: -6.0,
	NoiseEvent.Kind.DASH: -5.0,
	NoiseEvent.Kind.RING: 2.0,
	NoiseEvent.Kind.ECHO: 2.0,
	NoiseEvent.Kind.RUMBLE: 2.0,
}
## These can be soft or loud. The rest always sound the same.
const VARYING: Array[NoiseEvent.Kind] = [NoiseEvent.Kind.DIG, NoiseEvent.Kind.BURROW]

var _stats: HoarderStats
var _sounds: Dictionary[NoiseEvent.Kind, AudioStreamWAV] = {}
var _voices: Array[AudioStreamPlayer3D] = []
var _next := 0


func setup(bus: NoiseBus, stats: HoarderStats) -> void:
	_stats = stats
	for kind: NoiseEvent.Kind in BUS_VOLUME_DB:
		_sounds[kind] = PlaceholderSounds.make(kind)
	for _index: int in VOICES:
		var voice := AudioStreamPlayer3D.new()
		voice.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE
		voice.unit_size = 9.0
		add_child(voice)
		_voices.append(voice)
	bus.noise_made.connect(_on_noise)


func _on_noise(noise: NoiseEvent) -> void:
	var voice := _voices[_next]
	_next = (_next + 1) % VOICES
	voice.stream = _sounds[noise.kind]
	voice.volume_db = BUS_VOLUME_DB[noise.kind]
	if noise.kind in VARYING:
		voice.volume_db += linear_to_db(maxf(noise.loudness, 0.05))
	# Past this distance the noise is silent, matching what the eyes are allowed to see.
	voice.max_distance = noise.reach * _stats.hearing()
	voice.pitch_scale = randf_range(0.94, 1.06)
	voice.global_position = noise.position
	voice.play()
