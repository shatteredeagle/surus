extends GutTest
## What the leviathan can see, eat and hear in the real scene.

const TICKS := 60

var _phase: LeviathanPhase


func before_each() -> void:
	var scene := load("res://src/leviathan/leviathan_phase.tscn") as PackedScene
	_phase = scene.instantiate() as LeviathanPhase
	add_child_autofree(_phase)
	await wait_physics_frames(3)


func after_each() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _lit(body: GeometryInstance3D) -> bool:
	var heard: Variant = body.get_instance_shader_parameter(&"own_noise")
	return heard != null and (heard as Vector2).y > 0.0


func _maker(called: String) -> NoiseMaker:
	for child: Node in _phase.get_children():
		if child is NoiseMaker and child.name.begins_with(called):
			return child
	return null


func _key(code: Key, pressed: bool) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.pressed = pressed
	Input.parse_input_event(event)
	Input.flush_buffered_events()


func test_whatever_makes_noise_in_range_lights_up_and_the_rest_stays_dark() -> void:
	var at := _phase.leviathan.global_position
	for called: String in ["Creature", "Machine", "DistantHoarder"]:
		var maker := _maker(called)
		var body := maker.get_child(0) as EchoBody
		body.set_instance_shader_parameter(&"own_noise", Vector2(-1000, 0))
		maker.set_physics_process(false)
		_phase.bus.make(
			maker.kind, at + Vector3(2000, 0, 0), maker.reach, 1.0, maker.get_instance_id()
		)
		assert_false(_lit(body), "%s is too far away" % called)
		_phase.bus.make(
			maker.kind, at + Vector3(80, 0, 0), maker.reach, 1.0, maker.get_instance_id()
		)
		assert_true(_lit(body), called)
	var field := _phase.food.fields[0]
	field.set_instance_shader_parameter(&"own_noise", Vector2(-1000, 0))
	assert_eq(field.shown(), 0.0, "silent food is dark")
	_phase.bus.make(
		NoiseEvent.Kind.HUM, at + Vector3(80, 0, 0), 300.0, 1.0, field.get_instance_id()
	)
	assert_gt(field.shown(), 0.0)
	_phase.field.now += MoteField.FADE + 1.0
	assert_eq(field.shown(), 0.0, "and it fades")


func test_no_button_pings_here() -> void:
	_phase.tuning.hoarders_on = false
	await wait_physics_frames(3)
	_phase.field.forget_pings()
	for code: Key in [KEY_SPACE, KEY_SHIFT, KEY_L, KEY_W, KEY_ENTER]:
		_key(code, true)
		await wait_physics_frames(3)
		_key(code, false)
	assert_eq(_phase.field.ping_count(), 0)


func test_switches_remove_hoarders_their_light_and_the_rumble() -> void:
	assert_eq(_phase.hoarders.size(), _phase.tuning.hoarder_count)
	var maker := _phase.hoarders[0]
	var at := _phase.leviathan.global_position + Vector3(50, 0, 0)
	_phase.field.forget_pings()
	_phase.bus.make(NoiseEvent.Kind.PING, at, 130.0, 1.0, maker.get_instance_id())
	assert_eq(_phase.field.ping_count(), 1)
	_phase.panel.toggle(&"pings_light_rock")
	await wait_physics_frames(3)
	_phase.field.forget_pings()
	_phase.bus.make(NoiseEvent.Kind.PING, at, 130.0, 1.0, maker.get_instance_id())
	assert_eq(_phase.field.ping_count(), 0)
	_phase.panel.toggle(&"hoarders_on")
	await wait_physics_frames(3)
	assert_eq(_phase.hoarders.size(), 0)
	_phase.leviathan.velocity = Vector3.FORWARD * 20.0
	await wait_physics_frames(3)
	assert_gt(_phase.body_material.get_shader_parameter(&"rumble_strength") as float, 0.0)
	_phase.panel.toggle(&"rumble_on")
	await wait_physics_frames(3)
	assert_eq(_phase.body_material.get_shader_parameter(&"rumble_strength") as float, 0.0)


func test_only_an_open_mouth_eats() -> void:
	_phase.hunger.energy = 40.0
	_phase.food.fields[0].food.center = _phase.leviathan.global_position
	await wait_physics_frames(20)
	assert_eq(_phase.eaten, 0)
	_key(KEY_SPACE, true)
	await wait_physics_frames(40)
	_key(KEY_SPACE, false)
	assert_gt(_phase.eaten, 0)
	assert_gt(_phase.hunger.energy, 40.0)


func test_starving_ends_the_life_and_another_can_begin() -> void:
	_phase.hunger.energy = 0.001
	await wait_physics_frames(3)
	assert_true(_phase.hud.is_over())
	_phase.live_again()
	assert_false(_phase.hud.is_over())
	assert_true(_phase.hunger.is_running())
	assert_eq(_phase.food.fields.size(), 28)
	await wait_physics_frames(3)
	assert_eq(_phase.leviathan.global_position.distance_to(LeviathanWorld.START) < 5.0, true)


func test_enough_motes_and_few_nodes() -> void:
	var first := _phase.food.fields[0].food
	var gap := first.center.distance_to(_phase.leviathan.global_position)
	assert_lt(gap, _phase.food_tuning.hum_reach * first.loudness(0.0), "food in earshot at once")
	var motes := 0
	for field: MoteField in _phase.food.fields:
		motes += field.multimesh.instance_count
		assert_lt(field.get_child_count(), 3)
	assert_gt(motes, 5000)


func test_the_rumble_reaches_past_the_room_a_turn_needs() -> void:
	_phase.tuning.hoarders_on = false
	Engine.time_scale = 4.0
	Engine.physics_ticks_per_second = TICKS * 4
	for thrust: float in [0.3, 1.0]:
		var leviathan := _phase.leviathan
		leviathan.set_physics_process(true)
		leviathan.restart(LeviathanWorld.START, Vector3.FORWARD)
		(_phase.get("_input") as PlayerInput).active = false
		leviathan.controls.thrust = thrust
		await wait_physics_frames(5 * TICKS)
		var start := leviathan.global_position.z
		var reach := _phase.tuning.rumble_at(leviathan.speed_share())
		while leviathan.velocity.z < 0.0:
			leviathan.controls.yaw = -PI
			await wait_physics_frames(1)
		var needed := start - leviathan.global_position.z
		gut.p(
			"Thrust %.1f: a turn away needs %d units, the rumble shows %d" % [thrust, needed, reach]
		)
		assert_gt(reach, needed * 1.3)
	Engine.time_scale = 1.0
	Engine.physics_ticks_per_second = TICKS
