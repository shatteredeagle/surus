class_name HoarderPhase
extends Node3D
## The hoarder phase: builds its parts, hands them the shared noise bus, and joins them up.

const WALKERS := 4

@export var tuning: HoarderTuning
@export var hunter_tuning: HunterTuning
@export var upgrades: Array[UpgradeDef] = []
@export var body_material: ShaderMaterial
@export var surface_material: ShaderMaterial
## Off for scripted runs, which steer the hoarder themselves.
@export var player_controlled := true
@export var play_seed := 1

var bus := NoiseBus.new()
var shop: UpgradeShop
var stats: HoarderStats
var hoarder := Hoarder.new()
var field := EchoField.new()
var surface := DesertSurface.new()
var water := WaterField.new()
var hunter := Hunter.new()
var camera_rig := FollowCamera.new()
var hud := HoarderHud.new()
var panel := TuningPanel.new()
var times_caught := 0

var _until_ping := 0.0


func _ready() -> void:
	tuning = tuning.duplicate() as HoarderTuning
	shop = UpgradeShop.new(upgrades)
	stats = HoarderStats.new(tuning, shop)
	var rng := RandomNumberGenerator.new()
	rng.seed = play_seed

	_add_darkness()
	var world := HoarderWorld.new()
	add_child(world)
	world.setup(body_material)

	hoarder.position = HoarderWorld.START
	add_child(hoarder)
	hoarder.setup(stats, body_material)

	field.body_material = body_material
	field.surface_material = surface_material
	add_child(field)
	field.setup(bus, stats, hoarder)

	add_child(surface)
	surface.setup(bus, field, hoarder, surface_material)
	for _index: int in WALKERS:
		var walker := Walker.new()
		add_child(walker)
		walker.setup(bus, rng)

	add_child(water)
	water.setup(bus, stats, hoarder, body_material, rng)
	water.drained.connect(shop.earn)

	hunter.position = HoarderWorld.AREAS[&"crossed_beams"]
	add_child(hunter)
	hunter.setup(hunter_tuning, bus, hoarder, field, body_material, rng)
	hunter.caught_hoarder.connect(_on_caught)

	add_child(camera_rig)
	camera_rig.setup(hoarder, tuning)
	var audio := NoiseAudio.new()
	add_child(audio)
	audio.setup(bus, stats)
	add_child(hud)
	hud.setup(shop)
	add_child(panel)
	panel.setup(tuning)
	if player_controlled:
		_add_player()


func _physics_process(delta: float) -> void:
	_until_ping -= delta


## Sends a ping if the sense and the cooldown allow it.
func ping() -> bool:
	if field.mode == EchoField.Mode.LISTEN or _until_ping > 0.0:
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


func toggle_listening() -> void:
	var listening := field.mode == EchoField.Mode.LISTEN
	field.mode = EchoField.Mode.SPEAK if listening else EchoField.Mode.LISTEN
	hud.show_mode(field.mode)


func buy_upgrade(index: int) -> bool:
	var def := shop.defs[index]
	if shop.buy(def):
		hud.say(def.title)
		return true
	hud.say("%s costs %d water" % [def.title, shop.cost(def)])
	return false


func toggle_tuning() -> void:
	panel.visible = not panel.visible
	Input.mouse_mode = (Input.MOUSE_MODE_VISIBLE if panel.visible else Input.MOUSE_MODE_CAPTURED)


func _on_caught(by: Hunter) -> void:
	times_caught += 1
	var lost := shop.lose_share(hunter_tuning.water_lost)
	hoarder.push(by.global_position.direction_to(hoarder.global_position) * 16.0)
	hud.say("Caught: lost %d water" % roundi(lost))


func _add_player() -> void:
	var input := PlayerInput.new()
	add_child(input)
	input.setup(hoarder, tuning, panel)
	input.device_changed.connect(hud.show_controls)
	input.ping_pressed.connect(ping)
	input.listen_pressed.connect(toggle_listening)
	input.upgrade_pressed.connect(buy_upgrade)
	input.tuning_pressed.connect(toggle_tuning)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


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
