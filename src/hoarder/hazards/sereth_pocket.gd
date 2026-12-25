class_name SerethPocket
extends Node3D
## A pocket of Sereth, this game's own rare substance. Around it hang ghosts that echo just
## like water. They waver a little, and fall apart when touched.

const RADIUS := 1.6
const GHOSTS := 3

var _tuning: HazardTuning
var _ghosts: Array[EchoBody] = []
var _gone: Array[float] = []
var _time := 0.0


func setup(tuning: HazardTuning, material: Material, rng: RandomNumberGenerator) -> void:
	_tuning = tuning
	var core := SphereMesh.new()
	core.radius = RADIUS
	core.height = RADIUS * 2.0
	var body := EchoBody.create(core, material, Palette.SERETH)
	body.set_boost(1.3)
	add_child(body)
	var look := SphereMesh.new()
	look.radius = WaterPocket.RADIUS
	look.height = WaterPocket.RADIUS * 2.0
	var turn := rng.randf() * TAU
	for index: int in GHOSTS:
		var ghost := EchoBody.create(look, material, Palette.WATER)
		ghost.set_boost(WaterPocket.BRIGHTNESS)
		ghost.set_reach_scale(WaterPocket.REACH_SCALE)
		var angle := turn + TAU * index / GHOSTS
		var away := rng.randf_range(8.0, 12.0)
		ghost.position = Vector3(cos(angle) * away, rng.randf_range(-3, 3), sin(angle) * away)
		add_child(ghost)
		_ghosts.append(ghost)
		_gone.append(0.0)


func ghosts() -> Array[EchoBody]:
	return _ghosts


## Breaks the ghost at a place, if there is one, and returns true.
func touch(place: Vector3) -> bool:
	for index: int in GHOSTS:
		var gap := _ghosts[index].global_position.distance_to(place)
		if _ghosts[index].visible and gap < WaterPocket.RADIUS + Hoarder.RADIUS:
			_ghosts[index].hide()
			_gone[index] = _tuning.ghost_gone
			return true
	return false


func _physics_process(delta: float) -> void:
	_time += delta
	for index: int in GHOSTS:
		_gone[index] -= delta
		if _gone[index] <= 0.0:
			_ghosts[index].show()
		var waver := 1.0 + 0.07 * sin(_time * 5.0 + index * 2.0)
		_ghosts[index].scale = Vector3(waver, 2.0 - waver, waver)
