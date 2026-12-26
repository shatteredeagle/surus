class_name EchoBody
extends MeshInstance3D
## A mesh that stays dark until sound shows it. Colour carries meaning; see [Palette].


static func create(p_mesh: Mesh, p_material: Material, color: Color) -> EchoBody:
	var body := EchoBody.new()
	body.mesh = p_mesh
	body.material_override = p_material
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	body.set_instance_shader_parameter(&"echo_color", color)
	return body


## Lights the thing up because its own noise was heard.
func sounded(time: float, strength: float) -> void:
	light(self, time, strength)


## The same for anything drawn with an echo shader.
static func light(body: GeometryInstance3D, time: float, strength: float) -> void:
	body.set_instance_shader_parameter(&"own_noise", Vector2(time, strength))


func set_boost(boost: float) -> void:
	set_instance_shader_parameter(&"echo_boost", boost)


func set_reach_scale(scale_factor: float) -> void:
	set_instance_shader_parameter(&"reach_scale", scale_factor)


func set_longest_fade(seconds: float) -> void:
	set_instance_shader_parameter(&"longest_fade", seconds)


## Seconds the light of its own noise takes to fade.
func set_noise_fade(seconds: float) -> void:
	set_instance_shader_parameter(&"own_noise_fade", seconds)


func set_glow(glow: float) -> void:
	set_instance_shader_parameter(&"glow", glow)


## How much of the faint light around the hoarder it catches, from 0 to 1.
func set_ambient_share(share: float) -> void:
	set_instance_shader_parameter(&"ambient_share", share)
