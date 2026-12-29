extends GutTest

const CRUISE := 0.5
const SPEED := 26.0 * CRUISE
const LAYOUTS := 6

var _hunger: HungerTuning
var _tuning: LeviathanTuning


func before_each() -> void:
	_hunger = load("res://data/leviathan/hunger.tres") as HungerTuning
	_tuning = load("res://data/leviathan/tuning.tres") as LeviathanTuning


func test_only_food_past_a_full_reserve_is_left_to_grow_on() -> void:
	var clock := HungerClock.new(_hunger)
	clock.start()
	clock.energy = 90.0
	assert_eq(clock.eat(5.0), 0.0)
	assert_almost_eq(clock.eat(12.0), 7.0, 0.001)
	assert_eq(clock.energy, clock.reserve())


func test_all_food_grows_a_little_and_surplus_much_more() -> void:
	var fed := Growth.next_size(1.0, 10.0, 0.0, _tuning)
	var overfed := Growth.next_size(1.0, 10.0, 10.0, _tuning)
	assert_almost_eq(fed, 1.0 + 10.0 * _tuning.growth_rate, 0.0001)
	assert_almost_eq(overfed, fed + 10.0 * _tuning.growth_bonus, 0.0001)
	assert_gt(fed, 1.0)
	assert_gt(overfed - 1.0, (fed - 1.0) * 10.0, "overeating is the real way to grow")


func test_size_has_a_limit_and_never_shrinks() -> void:
	assert_eq(Growth.next_size(1.2, 0.0, 0.0, _tuning), 1.2)
	assert_eq(Growth.next_size(1.0, 9999.0, 9999.0, _tuning), _tuning.largest_size)
	assert_eq(Growth.next_size(3.0, 10.0, 10.0, _tuning), 3.0)


func test_hunger_follows_the_rule_for_size() -> void:
	var clock := HungerClock.new(_hunger)
	clock.start()
	var small := clock.drain_rate(CRUISE)
	clock.size = 2.0
	assert_almost_eq(clock.drain_rate(CRUISE), small * pow(2.0, _hunger.size_power), 0.0001)


## Average seconds of a life that swims a straight line through equal fields. Averaged over
## several layouts, so that one lucky field decides nothing.
func _life(body_size: float, motes: int, apart: float) -> float:
	var food := load("res://data/leviathan/food.tres") as FoodTuning
	var total := 0.0
	for layout: int in LAYOUTS:
		var rng := RandomNumberGenerator.new()
		rng.seed = layout + 1
		var fields: Array[FoodField] = []
		for index: int in ceili(_hunger.longest_life * SPEED / apart) + 1:
			var center := Vector3(0, 0, -apart * (index + 1))
			fields.append(FoodField.new(food, center, 40.0, motes, rng))
		total += _swim(fields, body_size, apart, food.mote_energy)
	return total / LAYOUTS


func _swim(fields: Array[FoodField], body_size: float, apart: float, worth: float) -> float:
	var clock := HungerClock.new(_hunger)
	clock.start(body_size)
	var place := Vector3.ZERO
	while clock.is_running():
		place.z -= SPEED * 0.1
		clock.tick(0.1, CRUISE)
		var next := clampi(roundi(-place.z / apart) - 1, 0, fields.size() - 1)
		var bite := fields[next].bite(place, _tuning.mouth_reach * body_size, clock.seconds)
		clock.eat(bite.size() * worth)
	return clock.seconds


func test_small_outlives_large_on_sparse_food_and_the_reverse_on_dense() -> void:
	# On still denser food both stay full, and old age ends both lives alike.
	var sparse := Vector2(_life(1.0, 60, 400.0), _life(2.0, 60, 400.0))
	var dense := Vector2(_life(1.0, 350, 400.0), _life(2.0, 350, 400.0))
	gut.p("Seconds for size 1 and 2: sparse %s, dense %s" % [sparse, dense])
	assert_gt(sparse.x, sparse.y)
	assert_gt(dense.y, dense.x)
