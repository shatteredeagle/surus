class_name MoteField
extends MultiMeshInstance3D
## Draws one field of food and lets it hum. All its motes are one MultiMesh, which is how
## Godot draws thousands of copies cheaply.

const FADE := 2.4
const CLOUD := 0.1

var food: FoodField

var _tuning: FoodTuning
var _bus: NoiseBus
var _field: EchoField
var _until_hum := 0.0
var _halo: Halo
var _heard := Vector2(-1000.0, 0.0)


func setup(
	p_food: FoodField, tuning: FoodTuning, bus: NoiseBus, field: EchoField, material: Material
) -> void:
	food = p_food
	_tuning = tuning
	_bus = bus
	_field = field
	material_override = material
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	extra_cull_margin = 4.0
	multimesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.use_custom_data = true
	multimesh.mesh = QuadMesh.new()
	multimesh.instance_count = food.places.size()
	for index: int in food.places.size():
		multimesh.set_instance_transform(index, Transform3D(Basis.IDENTITY, food.places[index]))
		_show_mote(index)
	_halo = Halo.create(food.radius * 1.5, Palette.FOOD)
	add_child(_halo)
	position = food.center
	field.register(get_instance_id(), self)
	_until_hum = tuning.hum_seconds * fposmod(food.center.x, 1.0)


func _exit_tree() -> void:
	_field.unregister(get_instance_id())


## Moves and hums. Called by the owner, so that it can also stand still.
func tick(delta: float, limits: AABB) -> void:
	food.move(delta, limits)
	position = food.center
	_until_hum -= delta
	if _until_hum > 0.0:
		return
	_until_hum = _tuning.hum_seconds
	var loudness := food.loudness(_field.now)
	if loudness > 0.0:
		var reach := _tuning.hum_reach * loudness
		_bus.make(NoiseEvent.Kind.HUM, food.center, reach, loudness, get_instance_id())


## Returns how many motes the mouth took.
func bite(mouth: Vector3, reach: float) -> int:
	var eaten := food.bite(mouth, reach, _field.now)
	for index: int in eaten:
		_show_mote(index)
	return eaten.size()


## How brightly it shows now, from its last hum.
func shown() -> float:
	var heard: Variant = get_instance_shader_parameter(&"own_noise")
	if heard == null:
		return 0.0
	_heard = heard
	return _heard.y * pow(clampf(1.0 - (_field.now - _heard.x) / FADE, 0.0, 1.0), 1.5)


func _process(_delta: float) -> void:
	# From afar single motes are too small to see, so the whole cloud glows as well.
	_halo.shine(shown() * CLOUD)


func _show_mote(index: int) -> void:
	var look := Color(food.back_at[index], fposmod(index * 0.618, 1.0), 0.0, 0.0)
	multimesh.set_instance_custom_data(index, look)
