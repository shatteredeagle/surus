class_name HoarderPhase
extends Node3D
## The hoarder phase: builds its parts, hands them the shared noise bus, and joins them up.

const WALKERS := 4

@export var tuning: HoarderTuning
@export var hunter_tuning: HunterTuning
@export var hazard_tuning: HazardTuning
@export var run_tuning: RunTuning
@export var upgrades: Array[UpgradeDef] = []
@export var body_material: ShaderMaterial
@export var surface_material: ShaderMaterial
@export var shell_material: ShaderMaterial
@export var sand_material: ShaderMaterial
## Off for scripted runs, which steer the hoarder themselves.
@export var player_controlled := true
@export var play_seed := 1

var bus := NoiseBus.new()
var shop: UpgradeShop
var stats: HoarderStats
var clock: RunClock
## The upgrades on show between two runs.
var offer: UpgradeOffer
var hoarder := Hoarder.new()
var field := EchoField.new()
var surface := DesertSurface.new()
var water := WaterField.new()
var hunter := Hunter.new()
var hazards := HazardField.new()
var edge := SandEdge.new()
var camera_rig := FollowCamera.new()
var hud := HoarderHud.new()
var panel := TuningPanel.new()
var between := BetweenRuns.new()
## Only there when a person plays.
var touch: TouchControls
var times_caught := 0

var _until_ping := 0.0
var _until_burrow_noise := 0.0
var _rng := RandomNumberGenerator.new()
var _offer_rng := RandomNumberGenerator.new()
var _input: PlayerInput


func _ready() -> void:
	tuning = tuning.duplicate() as HoarderTuning
	hunter_tuning = hunter_tuning.duplicate() as HunterTuning
	hazard_tuning = hazard_tuning.duplicate() as HazardTuning
	run_tuning = run_tuning.duplicate() as RunTuning
	shop = UpgradeShop.new(upgrades)
	stats = HoarderStats.new(tuning, shop)
	clock = RunClock.new(run_tuning)
	clock.ended.connect(_on_run_ended)
	_rng.seed = play_seed
	_offer_rng.seed = play_seed

	_add_darkness()
	var world := HoarderWorld.new()
	add_child(world)
	world.setup(body_material)

	hoarder.position = HoarderWorld.START
	add_child(hoarder)
	hoarder.setup(stats, body_material)

	field.body_material = body_material
	field.surface_material = surface_material
	field.shell_material = shell_material
	field.sand_material = sand_material
	add_child(field)
	field.setup(bus, stats, hoarder)

	add_child(surface)
	surface.setup(bus, field, hoarder, surface_material)
	for _index: int in WALKERS:
		var walker := Walker.new()
		add_child(walker)
		walker.setup(bus, _rng)

	add_child(hazards)
	hazards.setup(hazard_tuning, bus, field, hoarder, hunter, body_material, sand_material)
	hazards.sand_changed.connect(_on_sand_changed)
	hazards.ghost_touched.connect(_on_ghost_touched)
	add_child(edge)

	add_child(water)
	water.is_taken = hazards.is_taken
	water.setup(bus, stats, hoarder, body_material, _rng)
	water.drained.connect(clock.drink)

	hunter.position = HoarderWorld.AREAS[&"crossed_beams"]
	add_child(hunter)
	hunter.setup(hunter_tuning, stats, bus, hoarder, field, body_material, _rng)
	hunter.caught_hoarder.connect(_on_caught)

	add_child(camera_rig)
	camera_rig.setup(hoarder, tuning)
	var audio := NoiseAudio.new()
	add_child(audio)
	audio.setup(bus, stats)
	add_child(hud)
	hud.setup(shop, clock)
	add_child(panel)
	panel.setup([tuning, hunter_tuning, hazard_tuning, run_tuning])
	add_child(between)
	between.setup(shop)
	between.buy_asked.connect(buy_upgrade)
	between.redraw_asked.connect(redraw_offer)
	between.next_run_asked.connect(start_run)
	clock.start(stats.toughness())
	if player_controlled:
		_add_player()


func _physics_process(delta: float) -> void:
	edge.visible = hazard_tuning.edges_on
	_until_ping -= delta
	_make_burrow_noise(delta)
	clock.tick(delta)


## Sends a ping if the sense and the cooldown allow it.
func ping() -> bool:
	if not clock.is_running() or field.mode == EchoField.Mode.LISTEN or _until_ping > 0.0:
		return false
	_until_ping = tuning.ping_cooldown
	bus.make(
		NoiseEvent.Kind.PING,
		hoarder.global_position,
		stats.ping_reach(),
		tuning.ping_loudness,
		hoarder.get_instance_id()
	)
	return true


## A fast, loud burst forward. Hunters in range hear where it began.
func dash() -> bool:
	if not clock.is_running() or not hoarder.dash():
		return false
	bus.make(
		NoiseEvent.Kind.DASH,
		hoarder.global_position,
		tuning.dash_reach,
		tuning.dash_loudness,
		hoarder.get_instance_id()
	)
	return true


func toggle_listening() -> void:
	if not clock.is_running():
		return
	var listening := field.mode == EchoField.Mode.LISTEN
	field.mode = EchoField.Mode.SPEAK if listening else EchoField.Mode.LISTEN
	hud.show_mode(field.mode)


## Buys one of the upgrades on offer. Only possible between runs.
func buy_upgrade(index: int) -> bool:
	if clock.is_running() or not offer.buy(index):
		return false
	between.refresh()
	return true


func redraw_offer() -> void:
	if not clock.is_running() and offer.redraw():
		between.refresh()


## Leaves the screen between runs. The rock stays the same, and the water is somewhere new.
func start_run() -> void:
	if clock.is_running():
		return
	between.hide()
	hud.show()
	process_mode = Node.PROCESS_MODE_INHERIT
	hoarder.restart(HoarderWorld.START)
	camera_rig.snap()
	hunter.restart(HoarderWorld.AREAS[&"crossed_beams"])
	water.refill()
	field.forget_pings()
	_until_ping = 0.0
	clock.start(stats.toughness())
	if _input != null:
		_input.active = true
		touch.set_playing(true)
		_free_or_catch_mouse()


func _on_run_ended(found: float) -> void:
	shop.earn(found)
	offer = UpgradeOffer.new(shop.defs, shop, _offer_rng)
	if field.mode == EchoField.Mode.LISTEN:
		field.mode = EchoField.Mode.SPEAK
		hud.show_mode(field.mode)
	panel.hide()
	hud.hide()
	between.open(clock, offer)
	process_mode = Node.PROCESS_MODE_DISABLED
	if _input != null:
		_input.active = false
		touch.set_playing(false)
		_free_or_catch_mouse()


func _free_or_catch_mouse() -> void:
	var needs_pointer := panel.visible or between.visible or (touch != null and touch.visible)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if needs_pointer else Input.MOUSE_MODE_CAPTURED


func toggle_tuning() -> void:
	if not clock.is_running():
		return
	panel.visible = not panel.visible
	_free_or_catch_mouse()


func _make_burrow_noise(delta: float) -> void:
	_until_burrow_noise -= delta
	var loudness := BurrowNoise.loudness(
		hoarder.speed() / stats.burrow_speed(), hoarder.controls.thrust, tuning.burrow_quiet_share
	)
	# A current carries it, so it makes no sound of its own.
	if hoarder.flow != Vector3.ZERO or loudness <= 0.0 or _until_burrow_noise > 0.0:
		return
	_until_burrow_noise = tuning.burrow_noise_interval
	bus.make(
		NoiseEvent.Kind.BURROW,
		hoarder.global_position,
		tuning.burrow_reach * loudness,
		tuning.burrow_loudness * loudness,
		hoarder.get_instance_id()
	)


func _on_device_changed(device: PlayerInput.Device, pad_name: String) -> void:
	hud.show_controls(pad_name)
	touch.show_for_touch(device == PlayerInput.Device.TOUCH)
	hud.leave_room_for_touch(device == PlayerInput.Device.TOUCH)
	between.show_controls(pad_name)
	if device == PlayerInput.Device.TOUCH:
		between.hide_controls()


func _on_sand_changed(sand: HazardField.Sand) -> void:
	edge.enter(sand)


func _on_ghost_touched() -> void:
	hud.say("Only a Sereth ghost")


func _on_caught(by: Hunter) -> void:
	times_caught += 1
	hoarder.push(by.global_position.direction_to(hoarder.global_position) * 16.0)
	if clock.absorb_hit():
		hud.say("Caught, but tough enough: lost nothing")
		return
	var lost := clock.lose_share(hunter_tuning.water_lost)
	hud.say("Caught: lost %d water" % roundi(lost))


func _add_player() -> void:
	_input = PlayerInput.new()
	var input := _input
	add_child(input)
	input.device_changed.connect(_on_device_changed)
	touch = TouchControls.new()
	add_child(touch)
	touch.setup(panel)
	input.setup(hoarder, tuning, panel)
	input.ping_pressed.connect(ping)
	input.dash_pressed.connect(dash)
	input.listen_pressed.connect(toggle_listening)
	input.tuning_pressed.connect(toggle_tuning)


func _add_darkness() -> void:
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color.BLACK
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.glow_enabled = true
	environment.glow_intensity = 0.5
	var holder := WorldEnvironment.new()
	holder.environment = environment
	add_child(holder)
