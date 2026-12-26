class_name NoiseAudio
extends Node3D
## Plays every noise from the place it was made. A fixed pool of players keeps it cheap.

const VOICES := 14
## Distance in metres at which a sound has its own loudness. Digging fades more slowly.
const UNIT := 9.0
const FAR_UNIT := 14.0
const BUS_VOLUME_DB: Dictionary[NoiseEvent.Kind, float] = {
	NoiseEvent.Kind.PING: -8.0,
	NoiseEvent.Kind.DIG: 0.0,
	NoiseEvent.Kind.DRAIN: -10.0,
	NoiseEvent.Kind.FOOTSTEP: 0.0,
	NoiseEvent.Kind.BURROW: -10.0,
	NoiseEvent.Kind.DASH: -5.0,
	NoiseEvent.Kind.RING: 2.0,
	NoiseEvent.Kind.ECHO: 2.0,
	NoiseEvent.Kind.RUMBLE: 2.0,
	NoiseEvent.Kind.CREAK: 4.0,
	NoiseEvent.Kind.HUM: -4.0,
	NoiseEvent.Kind.CALL: 0.0,
	NoiseEvent.Kind.MACHINE: 0.0,
	NoiseEvent.Kind.SWIM: -16.0,
	NoiseEvent.Kind.GULP: -6.0,
}
## These can be soft or loud. The rest always sound the same.
const VARYING: Array[NoiseEvent.Kind] = [
	NoiseEvent.Kind.DIG, NoiseEvent.Kind.BURROW, NoiseEvent.Kind.HUM, NoiseEvent.Kind.SWIM
]

var _bus: NoiseBus
var _ears: Listener
var _head: Node3D
var _sounds: Dictionary[NoiseEvent.Kind, AudioStreamWAV] = {}
var _voices: Array[AudioStreamPlayer3D] = []
var _next := 0


## With [param head] given, noises that do not reach it take up no voice.
func setup(bus: NoiseBus, ears: Listener, head: Node3D = null) -> void:
	_bus = bus
	_ears = ears
	_head = head
	for kind: NoiseEvent.Kind in BUS_VOLUME_DB:
		_sounds[kind] = PlaceholderSounds.make(kind)
	for _index: int in VOICES:
		var voice := AudioStreamPlayer3D.new()
		voice.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE
		add_child(voice)
		_voices.append(voice)
	bus.noise_made.connect(_on_noise)


func _on_noise(noise: NoiseEvent) -> void:
	# Past this distance the noise is silent, matching what the eyes are allowed to see.
	var farthest := noise.reach * _ears.hearing() * _ears.heard_farther(noise.kind)
	if noise.kind == NoiseEvent.Kind.PING and _ears.far_pings() > 0.0:
		farthest = noise.reach * _ears.far_pings()
	if _head != null and _head.global_position.distance_to(noise.position) > farthest:
		return
	var voice := _voices[_next]
	_next = (_next + 1) % VOICES
	voice.stream = _sounds[noise.kind]
	voice.volume_db = BUS_VOLUME_DB[noise.kind]
	if noise.kind in VARYING:
		voice.volume_db += linear_to_db(sqrt(maxf(noise.loudness, 0.05)))
	voice.max_distance = farthest
	voice.unit_size = (FAR_UNIT if noise.kind == NoiseEvent.Kind.DIG else UNIT) * _ears.unit()
	voice.volume_db += linear_to_db(maxf(_let_through(noise), 0.001))
	voice.pitch_scale = randf_range(0.94, 1.06)
	voice.global_position = noise.position
	voice.play()


## Walls of dense sand hold back sound for the player too.
func _let_through(noise: NoiseEvent) -> float:
	var camera := get_viewport().get_camera_3d()
	if camera == null or not _bus.passage.is_valid():
		return 1.0
	return _bus.passage.call(noise.position, camera.global_position)
