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


func _playing() -> int:
	return (
		_phase
		. find_children("*", "AudioStreamPlayer3D", true, false)
		. filter(
			func(voice: AudioStreamPlayer3D) -> bool: return voice.stream != null and voice.playing
		)
		. size()
	)


func _stop_voices() -> void:
	for voice: Node in _phase.find_children("*", "AudioStreamPlayer3D", true, false):
		(voice as AudioStreamPlayer3D).stop()


func test_at_speed_a_distant_thing_is_neither_seen_nor_heard() -> void:
	var maker := _maker("Creature")
	var body := maker.get_child(0) as EchoBody
	maker.set_physics_process(false)
	_phase.food.set_physics_process(false)
	var far := _phase.leviathan.global_position + Vector3(maker.reach * 0.6, 0, 0)
	for fast: bool in [false, true]:
		_phase.ears.rush.tick(100.0, 1.0 if fast else 0.0, 1.0)
		body.set_instance_shader_parameter(&"own_noise", Vector2(-1000, 0))
		_stop_voices()
		_phase.bus.make(maker.kind, far, maker.reach, 1.0, maker.get_instance_id())
		assert_eq(_lit(body), not fast)
		assert_eq(_playing(), 0 if fast else 1, "ears agree with eyes")


func test_the_cue_rises_with_speed_and_is_steady_at_a_steady_speed() -> void:
	await wait_process_frames(3)
	assert_lt(_phase.rush_cue.strength(), 0.01)
	var quiet := _phase.rush_cue.volume_db()
	(_phase.get("_input") as PlayerInput).active = false
	Engine.time_scale = 4.0
	Engine.physics_ticks_per_second = TICKS * 4
	_phase.leviathan.controls.thrust = 1.0
	await wait_physics_frames(14 * TICKS)
	var strength := _phase.rush_cue.strength()
	assert_gt(strength, 0.6)
	assert_gt(_phase.rush_cue.volume_db(), quiet + 20.0)
	for _look: int in 30:
		await wait_physics_frames(2)
		assert_almost_eq(_phase.rush_cue.strength(), strength, 0.01, "no flicker")
	Engine.time_scale = 1.0
	Engine.physics_ticks_per_second = TICKS
	_phase.panel.slider(&"speed_cost").value = 0.0
	await wait_physics_frames(3)
	await wait_process_frames(2)
	assert_eq(_phase.rush_cue.strength(), 0.0)


func test_eating_when_full_grows_everything_and_a_new_life_is_small() -> void:
	(_phase.get("_input") as PlayerInput).active = false
	var leviathan := _phase.leviathan
	_phase.hunger.energy = 50.0
	_phase.food.fields[0].food.center = leviathan.global_position
	leviathan.controls.mouth = true
	await wait_physics_frames(40)
	assert_gt(_phase.eaten, 0)
	var fed := _phase.hunger.size
	assert_gt(fed, 1.0, "every meal counts")
	assert_lt(fed, 1.1, "but only a little")
	var mouth := leviathan.mouth_reach()
	var loss := _phase.hunger.drain_rate(0.5)
	leviathan.controls.mouth = false
	_phase.call("_grow", 0.0, 80.0)
	await wait_physics_frames(1)
	assert_lt(leviathan.size, 1.1, "it swells and does not jump")
	Engine.time_scale = 4.0
	Engine.physics_ticks_per_second = TICKS * 4
	await wait_physics_frames(6 * TICKS)
	Engine.time_scale = 1.0
	Engine.physics_ticks_per_second = TICKS
	await wait_process_frames(2)
	assert_almost_eq(leviathan.size, _phase.hunger.size, 0.01)
	assert_gt(leviathan.size, fed + 0.79)
	assert_gt(leviathan.mouth_reach(), mouth * 1.7)
	assert_almost_eq(_phase.camera_rig.zoom, leviathan.size, 0.01)
	assert_gt(_phase.hunger.drain_rate(0.5), loss * 1.7)
	var energy := _phase.hud.get("_energy") as EnergyBar
	assert_gt(energy.loss_width(), 1.0, "the bar shows what hunger takes")
	_phase.hunger.energy = 0.001
	await wait_physics_frames(3)
	_phase.live_again()
	assert_eq(leviathan.size, 1.0)
	assert_eq(_phase.hunger.size, 1.0)
