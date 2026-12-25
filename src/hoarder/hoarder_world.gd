class_name HoarderWorld
extends Node3D
## The gray-box underground: one large block of sand with solid rock in it. Five areas each
## have a landmark found nowhere else, because places that look alike in the dark are the
## common complaint about games like this one. The layout is the same every time.

const HALF_WIDTH := 70.0
const DEPTH := 42.0
const LAYOUT_SEED := 20261225
const BOULDERS := 70
const START := Vector3(0, -14, 26)
## Areas by name, with the centre of each.
const AREAS: Dictionary[StringName, Vector3] = {
	&"ring_of_spires": Vector3(0, -26, 0),
	&"arches": Vector3(44, -22, -42),
	&"stairs": Vector3(-44, -22, -42),
	&"clutch": Vector3(-44, -26, 42),
	&"crossed_beams": Vector3(44, -20, 42),
}

var _material: Material
var _rng := RandomNumberGenerator.new()


func setup(material: Material) -> void:
	_material = material
	_rng.seed = LAYOUT_SEED
	_build_shell()
	_build_spires(AREAS[&"ring_of_spires"])
	_build_arches(AREAS[&"arches"])
	_build_stairs(AREAS[&"stairs"])
	_build_clutch(AREAS[&"clutch"])
	_build_beams(AREAS[&"crossed_beams"])
	_build_boulders()


## The space creatures may use, a little inside the outer rock.
static func bounds() -> AABB:
	var half := HALF_WIDTH - 4.0
	return AABB(Vector3(-half, -DEPTH + 3.0, -half), Vector3(half * 2.0, DEPTH - 5.0, half * 2.0))


func _build_shell() -> void:
	var wide := HALF_WIDTH * 2.0 + 20.0
	_box(Vector3(0, -DEPTH - 5.0, 0), Vector3(wide, 10, wide))
	for side: int in [-1, 1]:
		var offset := side * (HALF_WIDTH + 5.0)
		_box(Vector3(offset, -DEPTH / 2.0, 0), Vector3(10, DEPTH + 12.0, wide))
		_box(Vector3(0, -DEPTH / 2.0, offset), Vector3(wide, DEPTH + 12.0, 10))


func _build_spires(center: Vector3) -> void:
	for index: int in 9:
		var angle := TAU * index / 9.0
		var place := center + Vector3(cos(angle), 0, sin(angle)) * 13.0
		var height := 20.0 + 6.0 * (index % 3)
		_cone(Vector3(place.x, -DEPTH + height / 2.0, place.z), 2.4, 0.3, height)


func _build_arches(center: Vector3) -> void:
	for index: int in 4:
		var torus := TorusMesh.new()
		torus.inner_radius = 6.5 + index
		torus.outer_radius = 8.5 + index
		torus.rings = 24
		torus.ring_segments = 10
		var tilt := Basis(Vector3.UP, 0.5) * Basis(Vector3.RIGHT, PI / 2.0)
		var place := center + Vector3(-4.5 + index * 3.0, 0, -13.5 + index * 9.0)
		_rock(torus, torus.create_trimesh_shape(), Transform3D(tilt, place))


func _build_stairs(center: Vector3) -> void:
	for index: int in 9:
		var turn := Basis(Vector3.UP, index * 0.45)
		var place := center + turn * Vector3(8, 0, 0) + Vector3.UP * (index * 3.4 - 14.0)
		_box(place, Vector3(11, 1.4, 6), turn)


func _build_clutch(center: Vector3) -> void:
	for index: int in 13:
		var angle := index * 2.4
		var place := center + Vector3(cos(angle), 0, sin(angle)) * (2.8 * sqrt(index))
		place.y = -DEPTH + 3.0 + 5.0 * absf(sin(index * 1.7))
		_ball(place, 2.0 + 1.6 * absf(cos(index * 1.3)))


func _build_beams(center: Vector3) -> void:
	for index: int in 7:
		var angle := index * 0.9
		var turn := Basis(Vector3(cos(angle), 0.4, sin(angle)).normalized(), 0.9 + index * 0.35)
		var offset := Vector3(sin(index * 2.1) * 6.0, index * 3.0 - 9.0, cos(index * 1.7) * 6.0)
		_box(center + offset, Vector3(1.8, 1.8, 30), turn)


func _build_boulders() -> void:
	var placed := 0
	while placed < BOULDERS:
		var limits := bounds()
		var place := Vector3(
			limits.position.x + _rng.randf() * limits.size.x,
			-DEPTH + 1.0 + pow(_rng.randf(), 1.6) * (DEPTH - 9.0),
			limits.position.z + _rng.randf() * limits.size.z
		)
		if not _is_open_ground(place):
			continue
		placed += 1
		var size := Vector3(
			_rng.randf_range(2, 5), _rng.randf_range(1.5, 4), _rng.randf_range(2, 5)
		)
		_box(place, size, Basis.from_euler(Vector3(_rng.randf(), _rng.randf() * TAU, _rng.randf())))


func _is_open_ground(place: Vector3) -> bool:
	if place.distance_to(START) < 10.0:
		return false
	for center: Vector3 in AREAS.values():
		if Vector2(place.x - center.x, place.z - center.z).length() < 20.0:
			return false
	return true


func _box(place: Vector3, size: Vector3, turn := Basis.IDENTITY) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var shape := BoxShape3D.new()
	shape.size = size
	_rock(mesh, shape, Transform3D(turn, place))


func _ball(place: Vector3, radius: float) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	var shape := SphereShape3D.new()
	shape.radius = radius
	_rock(mesh, shape, Transform3D(Basis.IDENTITY, place))


func _cone(place: Vector3, bottom: float, top: float, height: float) -> void:
	var mesh := CylinderMesh.new()
	mesh.bottom_radius = bottom
	mesh.top_radius = top
	mesh.height = height
	mesh.radial_segments = 14
	_rock(mesh, mesh.create_convex_shape(), Transform3D(Basis.IDENTITY, place))


func _rock(mesh: Mesh, shape: Shape3D, where: Transform3D) -> void:
	var rock := StaticBody3D.new()
	rock.collision_layer = Layers.ROCK
	rock.collision_mask = 0
	var collider := CollisionShape3D.new()
	collider.shape = shape
	rock.add_child(collider)
	rock.add_child(EchoBody.create(mesh, _material, Palette.ROCK))
	rock.transform = where
	add_child(rock)
