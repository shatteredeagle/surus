extends GutTest

const STEP := 0.1

var _tuning: RunTuning
var _clock: RunClock


func before_each() -> void:
	_tuning = (load("res://data/hoarder/run.tres") as RunTuning).duplicate() as RunTuning
	_clock = RunClock.new(_tuning)
	_clock.start()


func _run_out(water_per_second: float = 0.0) -> float:
	var seconds := 0.0
	while _clock.is_running() and seconds < 3600.0:
		_clock.drink(water_per_second * STEP)
		_clock.tick(STEP)
		seconds += STEP
	return seconds


func test_energy_falls_faster_the_longer_a_run_lasts() -> void:
	_clock.tick(1.0)
	var early := _tuning.full_energy - _clock.energy
	for _second: int in 50:
		_clock.tick(1.0)
	var before := _clock.energy
	_clock.tick(1.0)
	assert_gt(before - _clock.energy, early * 1.2)


func test_a_run_ends_even_with_unlimited_water() -> void:
	var fastest := (load("res://data/hoarder/tuning.tres") as HoarderTuning).drain_per_second
	assert_lt(_run_out(fastest), 3600.0)
	assert_false(_clock.is_running())


func test_a_fair_route_lasts_about_two_and_a_half_minutes() -> void:
	# Eight pockets of twelve.
	assert_between(_run_out(96.0 / 150.0), 130.0, 170.0)


func test_water_gives_back_energy_but_never_above_full() -> void:
	_clock.drink(5.0)
	assert_eq(_clock.energy, _tuning.full_energy)
	for _second: int in 60:
		_clock.tick(1.0)
	var before := _clock.energy
	_clock.drink(10.0)
	assert_almost_eq(_clock.energy, before + 10.0 * _tuning.energy_per_water, 0.001)
	assert_eq(_clock.found, 15.0)


func test_being_caught_takes_only_water_from_this_run() -> void:
	_clock.drink(20.0)
	_run_out()
	_clock.start()
	_clock.tick(10.0)
	_clock.drink(1.0)
	_clock.found = 30.0
	var energy := _clock.energy
	assert_eq(_clock.lose_share(0.5), 15.0)
	assert_eq(_clock.found, 15.0)
	assert_eq(_clock.energy, energy)
	assert_eq(_clock.life_total, 20.0)
	assert_true(_clock.is_running())


func test_a_run_ends_once_and_adds_to_the_life() -> void:
	var paid: Array[float] = []
	_clock.ended.connect(func(found: float) -> void: paid.append(found))
	_clock.drink(12.0)
	_run_out()
	_clock.tick(5.0)
	_clock.drink(5.0)
	assert_eq(paid, [12.0] as Array[float])
	assert_eq(_clock.energy, 0.0)
	_clock.start()
	assert_eq(_clock.found, 0.0)
	assert_eq(_clock.energy_share(), 1.0)
	_clock.drink(3.0)
	_run_out()
	assert_eq(_clock.life_total, 15.0)
	assert_eq(_clock.runs, 2)
