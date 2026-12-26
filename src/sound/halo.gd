class_name Halo
extends MeshInstance3D
## A faint glow around a thing. It is light and not an echo, so it needs no ping.

const SHADER := preload("res://src/sound/halo.gdshader")

static var _material: ShaderMaterial


static func create(radius: float, color: Color) -> Halo:
	if _material == null:
		_material = ShaderMaterial.new()
		_material.shader = SHADER
	var halo := Halo.new()
	var quad := QuadMesh.new()
	quad.size = Vector2.ONE * radius * 2.0
	halo.mesh = quad
	halo.material_override = _material
	halo.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	halo.set_instance_shader_parameter(&"halo_color", color)
	halo.hide()
	return halo


func shine(strength: float) -> void:
	visible = strength > 0.001
	if visible:
		set_instance_shader_parameter(&"strength", strength)
