class_name DriftingSand
extends MultiMeshInstance3D
## Loose specks around the camera. Without them, open sand shows no sign of movement.

const SPECKS := 900
const BOX := 260.0
const SHADER := preload("res://src/leviathan/drifting_sand.gdshader")


func _init() -> void:
	var look := ShaderMaterial.new()
	look.shader = SHADER
	look.set_shader_parameter(&"box_size", BOX)
	material_override = look
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var specks := MultiMesh.new()
	specks.transform_format = MultiMesh.TRANSFORM_3D
	specks.mesh = QuadMesh.new()
	specks.instance_count = SPECKS
	var rng := RandomNumberGenerator.new()
	for index: int in SPECKS:
		var place := Vector3(rng.randf(), rng.randf(), rng.randf()) * BOX
		specks.set_instance_transform(index, Transform3D(Basis.IDENTITY, place))
	multimesh = specks
	# The shader moves the specks, so Godot cannot know where they are drawn.
	custom_aabb = AABB(Vector3.ONE * -5000.0, Vector3.ONE * 10000.0)
