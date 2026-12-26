class_name EchoField
extends Node
## Turns noises into light. Pings light everything they reach. Any other noise lights only the
## thing that made it, and only if the listener could hear it. Digging hunters also send out
## ripples; see [NoiseRings].

enum Mode { SPEAK, LISTEN }

const MAX_PINGS := 32
const MAX_WALLS := 4

@export var body_material: ShaderMaterial
@export var surface_material: ShaderMaterial
@export var shell_material: ShaderMaterial
## Anything see-through that pings also light.
@export var sand_material: ShaderMaterial

var mode := Mode.SPEAK:
	set(value):
		mode = value
		if mode == Mode.LISTEN:
			forget_pings()
## Game time in seconds. It stops when the game pauses, unlike the shader's own clock.
var now := 0.0
var rings := NoiseRings.new()
## Off to show only who pinged.
var pings_light_rock := true

var _bus: NoiseBus
var _ears: Listener
var _listener: Node3D
var _bodies: Dictionary[int, GeometryInstance3D] = {}
var _origins: Array[Vector4] = []
var _reaches: Array[Vector4] = []


## Only a world with hunters has [param ripples].
func setup(bus: NoiseBus, ears: Listener, listener: Node3D, ripples: HoarderTuning = null) -> void:
	_bus = bus
	_ears = ears
	_listener = listener
	add_child(rings)
	if ripples != null:
		rings.setup(ripples, [body_material, surface_material], shell_material)
	show_walls([])
	bus.noise_made.connect(_on_noise)
	_send_uniforms()


func _process(delta: float) -> void:
	now += delta
	rings.show_at(now)
	_send_uniforms()


## Lets [param body] light up when the maker with [param maker_id] is heard.
func register(maker_id: int, body: GeometryInstance3D) -> void:
	_bodies[maker_id] = body


func unregister(maker_id: int) -> void:
	_bodies.erase(maker_id)


## Tells the shaders which walls stop pings and ripples.
func show_walls(walls: Array[SoundWall]) -> void:
	var ends := PackedVector4Array()
	var heights := PackedVector2Array()
	for wall: SoundWall in walls:
		ends.append(wall.ends())
		heights.append(Vector2(wall.bottom, wall.top))
	ends.resize(MAX_WALLS)
	heights.resize(MAX_WALLS)
	for material: ShaderMaterial in _lit_materials():
		material.set_shader_parameter(&"wall_count", walls.size())
		material.set_shader_parameter(&"wall_ends", ends)
		material.set_shader_parameter(&"wall_heights", heights)


func forget_pings() -> void:
	_origins.clear()
	_reaches.clear()


func ping_count() -> int:
	return _origins.size()


func _on_noise(noise: NoiseEvent) -> void:
	if noise.kind == NoiseEvent.Kind.PING:
		_hear_ping(noise)
		return
	var body: GeometryInstance3D = _bodies.get(noise.maker_id)
	if body == null:
		return
	var heard := _bus.loudness_at(noise, _listener.global_position, _ears.hearing())
	if heard > 0.0:
		EchoBody.light(body, now, sqrt(heard))
		if noise.kind == NoiseEvent.Kind.DIG:
			rings.add(noise.position, noise.loudness, heard, now)


## A ping lights all it reaches, and also whoever made it.
func _hear_ping(noise: NoiseEvent) -> void:
	var strength := noise.loudness
	if _ears.far_pings() > 0.0 and noise.maker_id != _listener.get_instance_id():
		strength = sqrt(_bus.loudness_at(noise, _listener.global_position, _ears.far_pings()))
	if strength <= 0.0:
		return
	if pings_light_rock:
		_add_ping(noise, strength)
	var body: GeometryInstance3D = _bodies.get(noise.maker_id)
	if body != null:
		EchoBody.light(body, now, strength)


func _add_ping(noise: NoiseEvent, strength: float) -> void:
	if _origins.size() == MAX_PINGS:
		_origins.pop_front()
		_reaches.pop_front()
	var at := noise.position
	_origins.append(Vector4(at.x, at.y, at.z, now))
	_reaches.append(Vector4(noise.reach, strength, 0.0, 0.0))


func _send_uniforms() -> void:
	for material: ShaderMaterial in _lit_materials():
		material.set_shader_parameter(&"now", now)
		material.set_shader_parameter(&"ping_count", _origins.size())
		material.set_shader_parameter(&"ping_origin_time", _padded(_origins))
		material.set_shader_parameter(&"ping_reach_strength", _padded(_reaches))
		material.set_shader_parameter(&"echo_fade", _ears.echo_fade())
		material.set_shader_parameter(&"ping_speed", _ears.ping_speed())
		material.set_shader_parameter(&"ambient", _ears.ambient())


func _lit_materials() -> Array[ShaderMaterial]:
	return [body_material, surface_material, sand_material]


func _padded(values: Array[Vector4]) -> PackedVector4Array:
	var packed := PackedVector4Array(values)
	packed.resize(MAX_PINGS)
	return packed
