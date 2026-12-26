class_name WaterPocket
extends Node3D
## A pocket of water to find by ping and drain by staying inside it.

signal emptied(pocket: WaterPocket)

const RADIUS := 2.4
## Water answers a ping from this much farther away than rock, so it is what pings show best.
const REACH_SCALE := 1.4
const BRIGHTNESS := 1.9
const HALO_RADIUS := 8.0
## How brightly the pocket itself shines, next to its halo.
const BODY_GLOW := 0.5

var amount := 0.0

var _full := 1.0
var _body: EchoBody
var _halo := Halo.create(HALO_RADIUS, Palette.WATER)


func setup(water: float, material: Material) -> void:
	amount = water
	_full = maxf(water, 0.01)
	var mesh := SphereMesh.new()
	mesh.radius = RADIUS
	mesh.height = RADIUS * 2.0
	_body = EchoBody.create(mesh, material, Palette.WATER)
	_body.set_boost(BRIGHTNESS)
	_body.set_reach_scale(REACH_SCALE)
	add_child(_body)
	add_child(_halo)


func glow(strength: float) -> void:
	_halo.shine(strength)
	_body.set_glow(strength * BODY_GLOW)


func touches(place: Vector3) -> bool:
	return global_position.distance_to(place) < RADIUS + Hoarder.RADIUS


## Removes up to [param wanted] water and returns how much came out.
func drain(wanted: float) -> float:
	var taken := minf(wanted, amount)
	amount -= taken
	_body.scale = Vector3.ONE * lerpf(0.35, 1.0, amount / _full)
	if amount <= 0.0 and taken > 0.0:
		emptied.emit(self)
	return taken
