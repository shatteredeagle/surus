class_name LeviathanWorld
extends RockWorld
## The gray-box deep: far wider than the hoarder's sand, with rock as large as hills. The
## layout is the same every time. One unit is about ten metres.

const HALF_WIDTH := 900.0
const DEPTH := 280.0
const LAYOUT_SEED := 20261226
const ROCKS := 230
const START := Vector3(0, -110, 0)
const LANDMARK_ROOM := 230.0
const ARCHES := Vector3(0, -170, -420)
const SPIRES := Vector3(-480, 0, 260)
const SHELVES := Vector3(500, -150, 220)

var _rng := RandomNumberGenerator.new()
var _ceiling := MeshInstance3D.new()
var _surface: ShaderMaterial


func setup(material: Material, surface: ShaderMaterial) -> void:
	_material = material
	_surface = surface
	_rng.seed = LAYOUT_SEED
	_build_shell()
	_build_arches()
	_build_spires()
	_build_shelves()
	_build_rocks()
	var plane := PlaneMesh.new()
	plane.size = Vector2.ONE * HALF_WIDTH * 2.0
	_ceiling.mesh = plane
	_ceiling.material_override = surface
	_ceiling.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_ceiling)


## The surface is brighter where the creature comes near it.
func show_near(place: Vector3) -> void:
	_surface.set_shader_parameter(&"hoarder_position", place)


## The space a creature can be in.
static func bounds() -> AABB:
	var wide := HALF_WIDTH * 2.0
	return AABB(Vector3(-HALF_WIDTH, -DEPTH, -HALF_WIDTH), Vector3(wide, DEPTH, wide))


func _build_shell() -> void:
	var wide := HALF_WIDTH * 2.0 + 200.0
	_box(Vector3(0, -DEPTH - 50.0, 0), Vector3(wide, 100, wide))
	for side: int in [-1, 1]:
		var offset := side * (HALF_WIDTH + 50.0)
		_box(Vector3(offset, -DEPTH / 2.0, 0), Vector3(100, DEPTH + 60.0, wide))
		_box(Vector3(0, -DEPTH / 2.0, offset), Vector3(wide, DEPTH + 60.0, 100))


## Three rings in a row, to swim through.
func _build_arches() -> void:
	for index: int in 3:
		var torus := TorusMesh.new()
		torus.inner_radius = 42.0 - index * 8.0
		torus.outer_radius = torus.inner_radius + 22.0
		torus.rings = 40
		torus.ring_segments = 14
		var turn := Basis(Vector3.UP, index * 0.25) * Basis(Vector3.RIGHT, PI / 2.0)
		var place := ARCHES + Vector3(index * 22.0, 0, -index * 110.0)
		_rock(torus, torus.create_trimesh_shape(), Transform3D(turn, place))


## A slalom of tall spires.
func _build_spires() -> void:
	for index: int in 7:
		var side := 34.0 if index % 2 == 0 else -34.0
		var height := 170.0 + 25.0 * (index % 4)
		var place := SPIRES + Vector3(side, -DEPTH + height / 2.0, index * 62.0 - 186.0)
		_cone(place, 24.0, 4.0, height)


func _build_shelves() -> void:
	for index: int in 5:
		var turn := Basis(Vector3.UP, index * 0.7)
		var place := SHELVES + Vector3(0, index * 45.0 - 90.0, 0) + turn * Vector3(50, 0, 0)
		_box(place, Vector3(170, 12, 90), turn)


func _build_rocks() -> void:
	var placed := 0
	while placed < ROCKS:
		var reach := HALF_WIDTH - 40.0
		var place := Vector3(
			_rng.randf_range(-reach, reach),
			-DEPTH + pow(_rng.randf(), 1.5) * (DEPTH - 50.0),
			_rng.randf_range(-reach, reach)
		)
		if not _is_open_ground(place):
			continue
		placed += 1
		var size := Vector3(
			_rng.randf_range(22, 75), _rng.randf_range(16, 60), _rng.randf_range(22, 75)
		)
		var turn := Vector3(_rng.randf() * 0.7, _rng.randf() * TAU, _rng.randf() * 0.7)
		_box(place, size, Basis.from_euler(turn))


func _is_open_ground(place: Vector3) -> bool:
	for center: Vector3 in [START, ARCHES, ARCHES + Vector3(0, 0, -200), SPIRES, SHELVES]:
		if Vector2(place.x - center.x, place.z - center.z).length() < LANDMARK_ROOM:
			return false
	return true
