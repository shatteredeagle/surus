class_name NoiseRings
extends Node
## Ripples that spread out from a noisy hunter and light what they pass. They have their own
## short list, so they never push out the player's pings.

const MAX_RINGS := 8

var _tuning: HoarderTuning
var _materials: Array[ShaderMaterial] = []
var _origins: Array[Vector4] = []
var _reaches: Array[Vector4] = []
## One see-through shell for each ring, so a ripple shows in open sand too.
var _shells: Array[MeshInstance3D] = []


func setup(tuning: HoarderTuning, lit: Array[ShaderMaterial], shell: Material) -> void:
	_tuning = tuning
	_materials = lit
	var ball := SphereMesh.new()
	ball.radius = 1.0
	ball.height = 2.0
	ball.radial_segments = 32
	ball.rings = 16
	for _index: int in MAX_RINGS:
		var body := MeshInstance3D.new()
		body.mesh = ball
		body.material_override = shell
		body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		body.hide()
		add_child(body)
		_shells.append(body)
	show_at(0.0)


## [param loudness] sets how far the ring spreads, [param heard] how brightly it shows.
func add(place: Vector3, loudness: float, heard: float, now: float) -> void:
	if _origins.size() == MAX_RINGS:
		_drop_oldest()
	_origins.append(Vector4(place.x, place.y, place.z, now))
	_reaches.append(Vector4(_tuning.ring_reach * loudness, sqrt(heard), 0.0, 0.0))


func count() -> int:
	return _origins.size()


func newest_reach() -> float:
	return _reaches[-1].x


func show_at(now: float) -> void:
	if _tuning == null:
		return
	while not _origins.is_empty() and now - _origins[0].w > _life(_reaches[0].x):
		_drop_oldest()
	for index: int in MAX_RINGS:
		_show_shell(index, now)
	var origins := PackedVector4Array(_origins)
	var reaches := PackedVector4Array(_reaches)
	origins.resize(MAX_RINGS)
	reaches.resize(MAX_RINGS)
	for material: ShaderMaterial in _materials:
		material.set_shader_parameter(&"ring_count", _origins.size())
		material.set_shader_parameter(&"ring_origin_time", origins)
		material.set_shader_parameter(&"ring_reach_strength", reaches)
		material.set_shader_parameter(&"ring_speed", _tuning.ring_speed)
		material.set_shader_parameter(&"ring_fade", _tuning.ring_fade)
		material.set_shader_parameter(&"ring_brightness", _tuning.ring_brightness)


func _show_shell(index: int, now: float) -> void:
	var shell := _shells[index]
	shell.visible = false
	if index >= _origins.size():
		return
	var origin := _origins[index]
	var radius := (now - origin.w) * _tuning.ring_speed
	var share := radius / maxf(_reaches[index].x, 0.01)
	if share <= 0.02 or share >= 1.0:
		return
	shell.visible = true
	shell.position = Vector3(origin.x, origin.y, origin.z)
	shell.scale = Vector3.ONE * radius
	var strength := _reaches[index].y * _tuning.ring_brightness * (1.0 - share)
	shell.set_instance_shader_parameter(&"strength", strength)


func _life(reach: float) -> float:
	return reach / maxf(_tuning.ring_speed, 0.1) + _tuning.ring_fade


func _drop_oldest() -> void:
	_origins.pop_front()
	_reaches.pop_front()
