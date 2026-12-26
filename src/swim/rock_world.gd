class_name RockWorld
extends Node3D
## Builds solid gray-box rock. Each phase lays out its own world with it.

var _material: Material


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
