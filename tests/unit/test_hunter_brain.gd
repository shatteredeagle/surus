extends GutTest

const BOUNDS := AABB(Vector3(-50, -40, -50), Vector3(100, 38, 100))
const FAR_AWAY := Vector3(999, 999, 999)
const HOME := Vector3(0, -20, 0)

var _tuning: HunterTuning
var _brain: HunterBrain


func before_each() -> void:
	_tuning = HunterTuning.new()
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	_brain = HunterBrain.new(_tuning, BOUNDS, rng)


func _wait(seconds: float, position: Vector3) -> void:
	for _tick: int in roundi(seconds * 10.0):
		_brain.tick(0.1, position, false, FAR_AWAY)


func test_wanders_inside_the_bounds_when_nothing_is_heard() -> void:
	for _step: int in 50:
		_brain.tick(0.1, _brain.target, false, FAR_AWAY)
		assert_eq(_brain.state, HunterBrain.State.WANDER)
		assert_true(BOUNDS.has_point(_brain.target))


func test_goes_to_where_it_heard_a_noise() -> void:
	var place := Vector3(20, -10, 5)
	_brain.hear(place, 0.5)
	_brain.tick(0.1, HOME, false, Vector3(1, 1, 1))
	assert_eq(_brain.state, HunterBrain.State.INVESTIGATE)
	assert_eq(_brain.target, place, "never the live prey position")


func test_louder_noise_wins_at_once_and_quieter_one_does_not() -> void:
	_brain.hear(Vector3(20, -10, 0), 0.5)
	_brain.hear(Vector3(-20, -10, 0), 0.4)
	assert_eq(_brain.target.x, 20.0)
	_brain.hear(Vector3(-30, -10, 0), 0.6)
	assert_eq(_brain.target.x, -30.0)


func test_newer_noise_wins_once_interest_has_faded() -> void:
	_brain.hear(Vector3(20, -10, 0), 0.5)
	_wait(3.0, HOME)
	_brain.hear(Vector3(-20, -10, 0), 0.4)
	assert_eq(_brain.target.x, -20.0)


func test_searches_then_gives_up() -> void:
	var place := Vector3(20, -10, 5)
	_brain.hear(place, 0.5)
	_brain.tick(0.1, place, false, FAR_AWAY)
	assert_eq(_brain.state, HunterBrain.State.SEARCH)
	_wait(_tuning.search_seconds + 0.5, place)
	assert_eq(_brain.state, HunterBrain.State.WANDER)


func test_gives_up_on_a_place_it_cannot_reach() -> void:
	_brain.hear(Vector3(20, -10, 5), 0.5)
	_wait(_tuning.patience_seconds + 0.5, HOME)
	assert_eq(_brain.state, HunterBrain.State.WANDER)


func test_lunges_on_touch_and_loses_track_when_touch_ends() -> void:
	_brain.tick(0.1, HOME, true, HOME + Vector3.RIGHT)
	assert_eq(_brain.state, HunterBrain.State.LUNGE)
	_brain.tick(0.1, HOME, false, FAR_AWAY)
	assert_eq(_brain.state, HunterBrain.State.SEARCH)
	assert_ne(_brain.target, FAR_AWAY)


func test_leaves_prey_alone_after_a_catch() -> void:
	_brain.back_off(HOME)
	_brain.hear(HOME, 1.0)
	_brain.tick(0.1, HOME, true, HOME)
	assert_eq(_brain.state, HunterBrain.State.BACK_OFF)
	_wait(_tuning.back_off_seconds + 0.2, HOME)
	assert_eq(_brain.state, HunterBrain.State.WANDER)
