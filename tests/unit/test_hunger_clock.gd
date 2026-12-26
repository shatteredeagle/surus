extends GutTest

const CRUISE := 0.6

var _tuning: HungerTuning


func before_each() -> void:
	_tuning = load("res://data/leviathan/hunger.tres") as HungerTuning


func _route(legs: int, seconds: float, pace: float, food: float) -> Array[Vector3]:
	var route: Array[Vector3] = []
	for _leg: int in legs:
		route.append(Vector3(seconds, pace, food))
	return route


func test_energy_falls_faster_with_speed_size_and_age() -> void:
	var clock := HungerClock.new(_tuning)
	clock.start()
	var still := clock.drain_rate(0.0)
	assert_gt(still, 0.0)
	assert_gt(clock.drain_rate(1.0), clock.drain_rate(0.5))
	assert_gt(clock.drain_rate(0.5), still)
	clock.size = 2.0
	assert_gt(clock.drain_rate(0.0), still)
	clock.size = 1.0
	clock.tick(60.0, 0.0)
	assert_gt(clock.drain_rate(0.0), still)


func test_food_fills_the_reserve_and_no_more() -> void:
	var clock := HungerClock.new(_tuning)
	clock.start(1.5)
	assert_eq(clock.energy, _tuning.full_energy * 1.5, "a larger body holds more")
	clock.tick(20.0, CRUISE)
	var hungry := clock.energy
	clock.eat(5.0)
	assert_almost_eq(clock.energy, hungry + 5.0, 0.001)
	clock.eat(10000.0)
	assert_eq(clock.energy, clock.reserve())


func test_life_expectancy_of_routes() -> void:
	var nothing := HungerClock.life_expectancy(_tuning, _route(1, 1.0, CRUISE, 0.0))
	assert_between(nothing, 80.0, 100.0)
	var fair := HungerClock.life_expectancy(_tuning, _route(60, 10.0, CRUISE, 12.5))
	assert_between(fair, 240.0, 360.0)
	var rushed := HungerClock.life_expectancy(_tuning, _route(1, 1.0, 1.0, 0.0))
	assert_lt(rushed, nothing * 0.75)


func test_the_frame_rate_does_not_change_a_life() -> void:
	var route := _route(20, 10.0, CRUISE, 12.5)
	var slow := HungerClock.life_expectancy(_tuning, route, 1.0, 1.0 / 30.0)
	var fast := HungerClock.life_expectancy(_tuning, route, 1.0, 1.0 / 120.0)
	assert_almost_eq(slow, fast, fast * 0.01)


func test_starving_is_told_once_and_is_final() -> void:
	var clock := HungerClock.new(_tuning)
	watch_signals(clock)
	clock.start()
	clock.tick(1000.0, 1.0)
	clock.eat(50.0)
	clock.tick(1.0, 1.0)
	assert_signal_emit_count(clock, "starved", 1)
	assert_eq(clock.energy, 0.0)
	assert_false(clock.is_running())


func test_unlimited_food_cannot_save_a_life() -> void:
	for body_size: float in [1.0, 4.0]:
		var clock := HungerClock.new(_tuning)
		clock.start(body_size)
		for _tick: int in ceili(_tuning.longest_life * 10.0) + 1:
			clock.eat(1.0e6)
			clock.tick(0.1, 0.0)
		assert_false(clock.is_running())
		assert_lte(clock.seconds, _tuning.longest_life + 0.1)
