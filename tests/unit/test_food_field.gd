extends GutTest

const CRUISE := 0.6
const SPEED := 26.0 * CRUISE
const MOUTH := 12.0

var _tuning: FoodTuning
var _rng := RandomNumberGenerator.new()


func before_each() -> void:
	_tuning = load("res://data/leviathan/food.tres") as FoodTuning
	_rng.seed = 5


func _field(motes: int, radius: float = 40.0, center: Vector3 = Vector3.ZERO) -> FoodField:
	return FoodField.new(_tuning, center, radius, motes, _rng)


func test_the_mouth_takes_what_it_covers_and_leaves_a_gap() -> void:
	var field := _field(700)
	var eaten := field.bite(Vector3(10, 0, 0), MOUTH, 1.0)
	assert_gt(eaten.size(), 5)
	assert_eq(field.motes_left(1.0), 700 - eaten.size())
	for index: int in 700:
		var covered := field.places[index].distance_to(Vector3(10, 0, 0)) <= MOUTH
		assert_eq(field.back_at[index] > 1.0, covered)
	assert_eq(field.bite(Vector3(10, 0, 0), MOUTH, 2.0).size(), 0, "nothing is left there")
	assert_eq(field.bite(Vector3(500, 0, 0), MOUTH, 2.0).size(), 0)


func test_food_grows_back_slowly() -> void:
	var field := _field(700)
	var eaten := field.bite(Vector3.ZERO, MOUTH, 0.0).size()
	assert_eq(field.motes_left(_tuning.recover_seconds * 0.5), 700 - eaten)
	assert_eq(field.motes_left(_tuning.recover_seconds * 1.5), 700)


func test_fields_drift_and_stay_inside() -> void:
	var limits := AABB(Vector3(-50, -50, -50), Vector3(100, 100, 100))
	var field := _field(10)
	field.move(1.0, limits)
	assert_almost_eq(field.center.length(), _tuning.drift_speed, 0.01)
	for _second: int in 500:
		field.move(1.0, limits)
		assert_true(limits.grow(3.0).has_point(field.center))


func test_dense_fields_and_full_fields_are_louder() -> void:
	var dense := _field(_tuning.dense_motes)
	var thin := _field(_tuning.thin_motes)
	assert_gt(dense.loudness(0.0), thin.loudness(0.0) * 1.5)
	var full := dense.loudness(0.0)
	for step: int in 9:
		dense.bite(Vector3(step * 8.0 - 32.0, 0, 0), 20.0, 0.0)
	assert_lt(dense.loudness(0.0), full)


## Swims through the centres of the fields and then on, until hunger wins.
func _life(route: Array[FoodField]) -> float:
	var clock := HungerClock.new(load("res://data/leviathan/hunger.tres") as HungerTuning)
	clock.start()
	var place := Vector3.ZERO
	var way := Vector3.FORWARD
	var next := 0
	var step := 0.1
	while clock.is_running():
		if next < route.size():
			way = place.direction_to(route[next].center)
			if place.distance_to(route[next].center) < SPEED * step:
				next += 1
		place += way * SPEED * step
		clock.tick(step, CRUISE)
		for field: FoodField in route:
			clock.eat(field.bite(place, MOUTH, clock.seconds).size() * _tuning.mote_energy)
	return clock.seconds


func test_a_detour_through_dense_food_beats_a_straight_thin_route() -> void:
	var thin: Array[FoodField] = []
	var dense: Array[FoodField] = []
	for index: int in 3:
		thin.append(_field(_tuning.thin_motes, 40.0, Vector3(0, 0, -400.0 * (index + 1))))
		var side := 200.0 if index % 2 == 0 else -200.0
		dense.append(_field(_tuning.dense_motes, 40.0, Vector3(side, 0, -400.0 * (index + 1))))
	var straight := _life(thin)
	var detour := _life(dense)
	gut.p("Life on thin food %d seconds, on dense food %d" % [straight, detour])
	assert_gt(detour, straight * 1.15)
