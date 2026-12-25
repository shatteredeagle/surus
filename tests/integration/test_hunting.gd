extends GutTest
## The noisy hoarder and the hunter that follows, played in the real scene.

const SCENE := preload("res://src/hoarder/hoarder_phase.tscn")

var _phase: HoarderPhase
var _made: Array[NoiseEvent] = []


func before_each() -> void:
	_phase = SCENE.instantiate() as HoarderPhase
	_phase.player_controlled = false
	add_child_autofree(_phase)
	_made.clear()
	_phase.bus.noise_made.connect(func(noise: NoiseEvent) -> void: _made.append(noise))
	await wait_physics_frames(3)


func _count(kind: NoiseEvent.Kind) -> int:
	return _made.filter(func(noise: NoiseEvent) -> bool: return noise.kind == kind).size()


func _send_hunter_away() -> void:
	_phase.hunter.set_physics_process(false)
	_phase.hunter.global_position = Vector3(0, -500, 0)


func test_burrowing_fast_is_heard_and_drifting_is_not() -> void:
	_send_hunter_away()
	_phase.hoarder.controls.thrust = 1.0
	await wait_seconds(2.0)
	assert_gt(_count(NoiseEvent.Kind.BURROW), 2)
	_phase.hoarder.controls.thrust = 0.0
	_made.clear()
	await wait_seconds(1.0)
	assert_eq(_count(NoiseEvent.Kind.BURROW), 0)


func test_dash_bursts_forward_once_loudly_and_settles() -> void:
	_send_hunter_away()
	var full := _phase.stats.burrow_speed()
	assert_true(_phase.dash())
	assert_false(_phase.dash())
	await wait_seconds(0.25)
	assert_gt(_phase.hoarder.speed(), full * 1.5)
	assert_eq(_count(NoiseEvent.Kind.DASH), 1)
	await wait_seconds(2.0)
	assert_lt(_phase.hoarder.speed(), full)


func test_hunter_goes_where_the_dash_began() -> void:
	var from := _phase.hoarder.global_position
	_phase.hunter.global_position = from + Vector3(0, 0, 18)
	_phase.dash()
	await wait_physics_frames(2)
	assert_eq(_phase.hunter.brain.target, from)


func test_noisy_hoarder_is_caught_up_with_even_in_a_straight_line() -> void:
	_phase.hoarder.global_position = Vector3(-55, -5, 0)
	_phase.hunter.global_position = Vector3(-63, -5, 0)
	_phase.hoarder.controls.aim(Vector3.RIGHT)
	_phase.hoarder.controls.thrust = 1.0
	for _second: int in 20:
		_phase.ping()
		await wait_seconds(0.5)
		if _phase.times_caught > 0:
			break
	assert_eq(_phase.times_caught, 1)
	assert_lt(_phase.hoarder.global_position.x, 60.0, "caught before the far wall")


func test_ripples_have_their_own_list_and_grow_with_noise() -> void:
	_send_hunter_away()
	for _ping: int in 3:
		_phase.bus.make(NoiseEvent.Kind.PING, Vector3.ZERO, 30.0, 1.0)
	var maker := _phase.hunter.get_instance_id()
	var near := _phase.hoarder.global_position + Vector3(5, 0, 0)
	_phase.bus.make(NoiseEvent.Kind.DIG, near, 26.0, 0.4, maker)
	var quiet := _phase.field.rings.newest_reach()
	for _dig: int in 50:
		_phase.bus.make(NoiseEvent.Kind.DIG, near, 26.0, 1.0, maker)
	assert_gt(_phase.field.rings.newest_reach(), quiet * 2.0)
	assert_eq(_phase.field.rings.count(), NoiseRings.MAX_RINGS)
	assert_eq(_phase.field.ping_count(), 3, "pings stay")
	await wait_seconds(3.0)
	assert_eq(_phase.field.rings.count(), 0, "old ripples are dropped")


func test_unheard_hunter_sends_no_ripple() -> void:
	_send_hunter_away()
	var far := _phase.hoarder.global_position + Vector3(60, 0, 0)
	_phase.bus.make(NoiseEvent.Kind.DIG, far, 26.0, 1.0, _phase.hunter.get_instance_id())
	assert_eq(_phase.field.rings.count(), 0)


func test_quiet_hunter_goes_silent_and_a_dash_wakes_it() -> void:
	_phase.hunter_tuning.rest_after = 0.5
	_phase.hunter.global_position = _phase.hoarder.global_position + Vector3(0, 0, 14)
	await wait_seconds(1.0)
	assert_true(_phase.hunter.brain.is_resting())
	_made.clear()
	await wait_seconds(1.5)
	assert_eq(_count(NoiseEvent.Kind.DIG), 0)
	_phase.dash()
	await wait_seconds(_phase.hunter_tuning.wake_seconds + 0.3)
	assert_gt(_count(NoiseEvent.Kind.DIG), 0)
	assert_false(_phase.hunter.brain.is_resting())


func test_hunter_sliders_work_and_reset() -> void:
	_phase.panel.slider(&"chase_fastest").value = 20.0
	assert_eq(_phase.hunter_tuning.chase_fastest, 20.0)
	assert_string_contains(_phase.panel.values_as_text(), "chase_fastest = 20.0")
	_phase.panel.reset()
	assert_eq(_phase.hunter_tuning.chase_fastest, 11.0)
