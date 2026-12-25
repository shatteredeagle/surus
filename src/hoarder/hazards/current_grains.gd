class_name CurrentGrains
extends MultiMeshInstance3D
## Streaks of sand in a small ring around the hoarder while a current carries it. They run
## the way it is carried, fastest in the middle of the current, so the slow side is the way out.

const COUNT := 44
const NEAREST := 1.3
const FARTHEST := 3.6
const HALF_LENGTH := 4.0
## Speed past the hoarder, as a share of the current's own speed.
const FASTEST := 0.6
const SLOWEST := 0.12
const FADE_SECONDS := 0.25

var _hoarder: Hoarder
var _tuning: HazardTuning
## Around the hoarder: angle, distance, and place along the flow.
var _places: Array[Vector3] = []
var _current: SandCurrent
var _strength := 0.0


func setup(hoarder: Hoarder, tuning: HazardTuning, rng: RandomNumberGenerator) -> void:
	_hoarder = hoarder
	_tuning = tuning
	top_level = true
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var streak := BoxMesh.new()
	streak.size = Vector3(0.05, 0.05, 1.0)
	multimesh = MultiMesh.new()
	multimesh.transform_format = MultiMesh.TRANSFORM_3D
	multimesh.use_colors = true
	multimesh.mesh = streak
	multimesh.instance_count = COUNT
	custom_aabb = AABB(Vector3.ONE * -6.0, Vector3.ONE * 12.0)
	var look := StandardMaterial3D.new()
	look.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	look.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	look.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	look.vertex_color_use_as_albedo = true
	material_override = look
	for index: int in COUNT:
		var along := rng.randf_range(-HALF_LENGTH, HALF_LENGTH)
		var away := lerpf(NEAREST, FARTHEST, sqrt(rng.randf()))
		_places.append(Vector3(TAU * index / COUNT, away, along))
	hide()


## Shows this current's flow, or fades out for null.
func follow(current: SandCurrent) -> void:
	if current != null:
		_current = current


func strength() -> float:
	return _strength


## How far along the flow one streak is from the hoarder.
func place_along(index: int) -> float:
	return _places[index].z


## How fast sand streams past at a place, in metres per second.
func speed_at(place: Vector3) -> float:
	var share := lerpf(FASTEST, SLOWEST, _current.edge_share(place))
	return _tuning.current_speed * share


func _process(delta: float) -> void:
	var inside := _current != null and _hoarder.flow != Vector3.ZERO
	_strength = move_toward(_strength, 1.0 if inside else 0.0, delta / FADE_SECONDS)
	visible = _strength > 0.0 and _tuning.grain_brightness > 0.0
	if not visible:
		return
	global_position = _hoarder.global_position
	var flow := _current.direction()
	var turn := Basis.looking_at(flow, Vector3.UP if absf(flow.y) < 0.9 else Vector3.RIGHT)
	for index: int in COUNT:
		var spot := _places[index]
		var side := turn * Vector3(cos(spot.x), sin(spot.x), 0.0) * spot.y
		var speed := speed_at(global_position + side)
		spot.z = wrapf(spot.z + speed * delta, -HALF_LENGTH, HALF_LENGTH)
		_places[index] = spot
		# Faster sand draws longer streaks. Both ends of the ring fade, so none pops in.
		var length := clampf(speed * 0.12, 0.25, 1.6)
		var streak := Transform3D(turn.scaled_local(Vector3(1, 1, length)), side + flow * spot.z)
		var fade := 1.0 - absf(spot.z) / HALF_LENGTH
		multimesh.set_instance_transform(index, streak)
		multimesh.set_instance_color(
			index, Palette.CURRENT * (fade * _strength * _tuning.grain_brightness)
		)
