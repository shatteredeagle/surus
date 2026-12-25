class_name DesertSurface
extends MeshInstance3D
## The surface overhead. It shows footsteps as ripples and rises above the hoarder.

const MAX_STEPS := 32
const BULGE_DEPTH := 7.0
const BULGE_HEIGHT := 1.6

var _material: ShaderMaterial
var _field: EchoField
var _hoarder: Hoarder
var _steps: Array[Vector4] = []
var _bulge := 0.0


func setup(bus: NoiseBus, field: EchoField, hoarder: Hoarder, material: ShaderMaterial) -> void:
	_field = field
	_hoarder = hoarder
	_material = material
	var plane := PlaneMesh.new()
	plane.size = Vector2.ONE * HoarderWorld.HALF_WIDTH * 2.0
	plane.subdivide_width = 180
	plane.subdivide_depth = 180
	mesh = plane
	material_override = material
	extra_cull_margin = 4.0
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	bus.noise_made.connect(_on_noise)


func _process(delta: float) -> void:
	var closeness := clampf(1.0 - (_hoarder.depth() - 0.6) / BULGE_DEPTH, 0.0, 1.0)
	_bulge = lerpf(_bulge, closeness * closeness * BULGE_HEIGHT, 1.0 - exp(-3.0 * delta))
	_material.set_shader_parameter(&"bulge_height", _bulge)
	_material.set_shader_parameter(&"hoarder_position", _hoarder.global_position)


func bulge() -> float:
	return _bulge


func step_count() -> int:
	return _steps.size()


func last_step() -> Vector2:
	return Vector2(_steps[-1].x, _steps[-1].y)


func _on_noise(noise: NoiseEvent) -> void:
	if noise.kind != NoiseEvent.Kind.FOOTSTEP:
		return
	if _steps.size() == MAX_STEPS:
		_steps.pop_front()
	_steps.append(Vector4(noise.position.x, noise.position.z, _field.now, noise.loudness))
	var packed := PackedVector4Array(_steps)
	packed.resize(MAX_STEPS)
	_material.set_shader_parameter(&"step_place_time", packed)
	_material.set_shader_parameter(&"step_count", _steps.size())
