class_name FeedingGround
extends Node3D
## All the food in the leviathan's world.

const EDGE := 120.0
const APART := 150.0
const START_ROOM := 160.0
const TRIES := 60
const FIRST_FOOD := 210.0

var fields: Array[MoteField] = []

var _tuning: FoodTuning
var _bus: NoiseBus
var _echoes: EchoField
var _material: Material
var _rng: RandomNumberGenerator


func setup(
	tuning: FoodTuning,
	bus: NoiseBus,
	echoes: EchoField,
	material: Material,
	rng: RandomNumberGenerator
) -> void:
	_tuning = tuning
	_bus = bus
	_echoes = echoes
	_material = material
	_rng = rng
	grow()


## Puts new fields in new places.
func grow() -> void:
	for field: MoteField in fields:
		field.queue_free()
	fields.clear()
	for index: int in _tuning.dense_fields + _tuning.thin_fields:
		var motes := _tuning.dense_motes if index < _tuning.dense_fields else _tuning.thin_motes
		var radius := _rng.randf_range(_tuning.smallest_radius, _tuning.largest_radius)
		var field := MoteField.new()
		add_child(field)
		var place := _first_place() if index == 0 else _free_place()
		var food := FoodField.new(_tuning, place, radius, motes, _rng)
		field.setup(food, _tuning, _bus, _echoes, _material)
		fields.append(field)


## Eats with an open mouth, and returns the energy in the food.
func feed(mouth: Vector3, reach: float) -> float:
	var motes := 0
	for field: MoteField in fields:
		motes += field.bite(mouth, reach)
	return motes * _tuning.mote_energy


static func limits() -> AABB:
	return LeviathanWorld.bounds().grow(-EDGE)


func _physics_process(delta: float) -> void:
	for field: MoteField in fields:
		field.tick(delta, limits())


## A life begins with rich food within hearing, somewhere ahead.
func _first_place() -> Vector3:
	var way := Vector3.FORWARD.rotated(Vector3.UP, _rng.randf_range(-0.6, 0.6))
	return LeviathanWorld.START + way * FIRST_FOOD


func _free_place() -> Vector3:
	var place := Vector3.ZERO
	for _try: int in TRIES:
		var reach := LeviathanWorld.HALF_WIDTH - EDGE
		place = Vector3(
			_rng.randf_range(-reach, reach),
			_rng.randf_range(-LeviathanWorld.DEPTH + 60.0, -45.0),
			_rng.randf_range(-reach, reach)
		)
		if _is_free(place):
			break
	return place


func _is_free(place: Vector3) -> bool:
	if place.distance_to(LeviathanWorld.START) < START_ROOM:
		return false
	return fields.all(
		func(other: MoteField) -> bool: return other.food.center.distance_to(place) > APART
	)
