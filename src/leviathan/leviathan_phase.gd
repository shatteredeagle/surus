class_name LeviathanPhase
extends Node3D
## The leviathan phase: swim, listen for food and eat it before hunger wins. Nothing here
## pings except the distant hoarders. Whatever makes a noise lights up (decision-008).

const CREATURES := 6
const MACHINES := 4
const SWIM_NOISE_SECONDS := 0.45
const SWIM_NOISE_REACH := 200.0
const GULP_SECONDS := 0.16

@export var tuning: LeviathanTuning
@export var hunger_tuning: HungerTuning
@export var food_tuning: FoodTuning
@export var body_material: ShaderMaterial
@export var surface_material: ShaderMaterial
@export var food_material: ShaderMaterial
## Off for scripted runs, which steer the leviathan themselves.
@export var player_controlled := true
@export var play_seed := 1

var bus := NoiseBus.new()
var ears: LeviathanEars
var hunger: HungerClock
var field := EchoField.new()
var leviathan := Leviathan.new()
var world := LeviathanWorld.new()
var food := FeedingGround.new()
var camera_rig := FollowCamera.new()
var panel := TuningPanel.new()
var hud := LeviathanHud.new()
var rush_cue := RushCue.new()
var hoarders: Array[NoiseMaker] = []
## Only there when a person plays.
var touch: TouchControls
var eaten := 0

var _input: PlayerInput
var _ear := AudioListener3D.new()
var _rng := RandomNumberGenerator.new()
var _until_swim_noise := 0.0
var _overeaten := false
var _until_gulp := 0.0


func _ready() -> void:
	tuning = tuning.duplicate() as LeviathanTuning
	hunger_tuning = hunger_tuning.duplicate() as HungerTuning
	food_tuning = food_tuning.duplicate() as FoodTuning
	ears = LeviathanEars.new(tuning)
	hunger = HungerClock.new(hunger_tuning)
	hunger.starved.connect(_on_starved)
	_rng.seed = play_seed
	add_child(Darkness.new())
	add_child(world)
	world.setup(body_material, surface_material)
	add_child(DriftingSand.new())
	leviathan.position = LeviathanWorld.START
	add_child(leviathan)
	leviathan.setup(tuning, body_material)
	field.body_material = body_material
	field.surface_material = surface_material
	field.sand_material = food_material
	add_child(field)
	field.setup(bus, ears, leviathan)
	add_child(food)
	food.setup(food_tuning, bus, field, food_material, _rng)
	for _index: int in CREATURES:
		_add_maker(NoiseMaker.creature(body_material))
	for _index: int in MACHINES:
		_add_maker(NoiseMaker.machine(body_material))
	add_child(camera_rig)
	camera_rig.setup(leviathan, tuning)
	camera_rig.snap()
	# It hears from its head, not from the camera far behind, so eyes and ears agree.
	add_child(_ear)
	_ear.make_current()
	var audio := NoiseAudio.new()
	add_child(audio)
	audio.setup(bus, ears, leviathan)
	add_child(rush_cue)
	add_child(hud)
	hud.setup()
	hud.show_hint(InputHints.swimming("", OS.has_feature("web")))
	hud.again_asked.connect(live_again)
	hud.leave_asked.connect(StartList.open.bind(get_tree()))
	add_child(panel)
	panel.sliders = LeviathanSliders.SLIDERS
	panel.extras = LeviathanSliders.EXTRAS
	panel.leave_asked.connect(StartList.open.bind(get_tree()))
	panel.setup([tuning, hunger_tuning, food_tuning])
	hunger.start()
	if player_controlled:
		_add_player()


func _physics_process(delta: float) -> void:
	field.pings_light_rock = tuning.pings_light_rock
	_keep_hoarders()
	var share := leviathan.speed_share()
	ears.rush.tick(delta, share, tuning.speed_response)
	hunger.tick(delta, share)
	if not hunger.is_running():
		return
	_make_swim_noise(delta, share)
	_until_gulp -= delta
	if leviathan.is_mouth_open():
		_eat()


func _process(delta: float) -> void:
	if _input != null and _input.active and not _input.is_touching():
		leviathan.controls.mouth = Input.is_action_pressed(&"ping")
	_show_rumble()
	rush_cue.show_lost(1.0 - ears.speed_share_left(), delta)
	leviathan.show_effort()
	world.show_near(leviathan.global_position)
	_ear.global_transform = Transform3D(
		camera_rig.camera().global_basis.orthonormalized(), leviathan.global_position
	)
	camera_rig.zoom = leviathan.size
	hud.show_energy(hunger, leviathan.speed_share())


## Starts a new life, with the food somewhere else.
func live_again() -> void:
	if hunger.is_running():
		return
	eaten = 0
	leviathan.restart(LeviathanWorld.START, Vector3.FORWARD)
	leviathan.controls.mouth = false
	camera_rig.zoom = 1.0
	camera_rig.snap()
	food.grow()
	field.forget_pings()
	ears.rush.reset()
	_overeaten = false
	hud.start()
	hunger.start()
	leviathan.set_physics_process(true)
	if _input != null:
		_input.active = true
		touch.set_playing(true)
	_free_or_catch_mouse()


func toggle_tuning() -> void:
	if not hunger.is_running():
		return
	panel.visible = not panel.visible
	_free_or_catch_mouse()


func _eat() -> void:
	var energy := food.feed(leviathan.mouth(), leviathan.mouth_reach())
	if energy <= 0.0:
		return
	_grow(energy, hunger.eat(energy))
	eaten += roundi(energy / maxf(food_tuning.mote_energy, 0.001))
	if _until_gulp <= 0.0:
		_until_gulp = GULP_SECONDS
		bus.make(NoiseEvent.Kind.GULP, leviathan.mouth(), 120.0, 0.5, leviathan.get_instance_id())


## All food makes it a little larger, and food past a full reserve much more.
func _grow(food_eaten: float, surplus: float) -> void:
	if surplus > 0.0 and not _overeaten:
		_overeaten = true
		hud.say("Full. Overeating makes you grow fast, and a bigger body starves sooner")
	hunger.size = Growth.next_size(hunger.size, food_eaten, surplus, tuning)
	leviathan.grow_to(hunger.size)


func _on_starved(seconds: float) -> void:
	leviathan.velocity = Vector3.ZERO
	leviathan.set_physics_process(false)
	panel.hide()
	hud.end(seconds, eaten, hunger.size)
	if _input != null:
		_input.active = false
		touch.set_playing(false)
	_free_or_catch_mouse()


func _make_swim_noise(delta: float, share: float) -> void:
	_until_swim_noise -= delta
	if share < 0.05 or _until_swim_noise > 0.0:
		return
	_until_swim_noise = SWIM_NOISE_SECONDS
	bus.make(
		NoiseEvent.Kind.SWIM,
		leviathan.global_position,
		SWIM_NOISE_REACH * share,
		share,
		leviathan.get_instance_id()
	)


## Its own rumble shows rock, and only rock, while it moves.
func _show_rumble() -> void:
	var share := leviathan.speed_share()
	var strength := tuning.rumble_brightness * sqrt(share) if tuning.rumble_on else 0.0
	body_material.set_shader_parameter(&"rumble_strength", strength if share > 0.02 else 0.0)
	body_material.set_shader_parameter(&"rumble_reach", tuning.rumble_at(share))
	body_material.set_shader_parameter(&"rumble_place", leviathan.global_position)


func _keep_hoarders() -> void:
	var wanted := tuning.hoarder_count if tuning.hoarders_on else 0
	while hoarders.size() < wanted:
		var hoarder := NoiseMaker.hoarder(body_material, tuning)
		_add_maker(hoarder)
		hoarders.append(hoarder)
	while hoarders.size() > wanted:
		(hoarders.pop_back() as NoiseMaker).queue_free()
	for hoarder: NoiseMaker in hoarders:
		hoarder.reach = tuning.hoarder_ping_reach


func _add_maker(maker: NoiseMaker) -> void:
	add_child(maker)
	maker.setup(bus, field, _rng)


func _add_player() -> void:
	_input = PlayerInput.new()
	add_child(_input)
	_input.device_changed.connect(_on_device_changed)
	touch = TouchControls.new()
	add_child(touch)
	touch.tuning_place = Vector2(70, 42)
	touch.setup(panel, ["Mouth", "", ""])
	_input.setup(leviathan, tuning, panel)
	_input.tuning_pressed.connect(toggle_tuning)
	_input.ping_pressed.connect(_on_mouth_pressed)


## On a phone both thumbs are on the sticks, so there a tap opens or closes the mouth.
func _on_mouth_pressed() -> void:
	if _input.is_touching():
		leviathan.controls.mouth = not leviathan.controls.mouth


func _free_or_catch_mouse() -> void:
	if _input == null:
		return
	var needs_pointer := panel.visible or hud.is_over() or touch.visible
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if needs_pointer else Input.MOUSE_MODE_CAPTURED


func _on_device_changed(device: PlayerInput.Device, pad_name: String) -> void:
	var touching := device == PlayerInput.Device.TOUCH
	hud.show_hint(InputHints.swimming(pad_name, OS.has_feature("web")), not touching)
	touch.show_for_touch(touching)
