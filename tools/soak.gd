extends SceneTree
## Plays the hoarder phase for ten game minutes with a scripted player, faster than real time.
## It fails if the player cannot find water, buy upgrades and get chased, or if objects or
## memory keep growing. Usage: tools/soak.sh [game minutes]

const SCENE := "res://src/hoarder/hoarder_phase.tscn"
const FPS := 60

var _phase: HoarderPhase
var _minutes := 10
var _frame := 0
var _target: WaterPocket
var _chases := 0
var _was_chasing := false
var _pockets := 0
var _bought := 0
var _early := Vector2.INF
var _late := Vector2.INF
var _stuck_frames := 0
var _last_place := Vector3.ZERO
var _detour := 0
## The next target is the first of a run, so no pocket was drained for it.
var _starting := true


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() > 0:
		_minutes = maxi(args[0].to_int(), 3)
	_phase = (load(SCENE) as PackedScene).instantiate() as HoarderPhase
	_phase.player_controlled = false
	root.add_child(_phase)


func _physics_process(_delta: float) -> bool:
	_frame += 1
	if _frame < 5:
		return false
	if not _phase.clock.is_running():
		_shop()
		_phase.start_run()
		_target = null
		_starting = true
		return false
	if _phase.water.pockets().is_empty():
		return false
	_steer()
	if _frame % (FPS * 3) == 0:
		_phase.ping()
	if _frame % (FPS * 45) == 0:
		_phase.toggle_listening()
		_phase.toggle_listening()
	var chasing := _phase.hunter.brain.state == HunterBrain.State.INVESTIGATE
	if chasing and not _was_chasing:
		_chases += 1
	_was_chasing = chasing
	if _frame % FPS == 0:
		_measure()
	if _frame >= FPS * 60 * _minutes:
		_report()
		return true
	return false


## Swims to the nearest pocket it could plausibly know about, and sidesteps when stuck.
func _steer() -> void:
	var hoarder := _phase.hoarder
	if not is_instance_valid(_target) or _target.is_queued_for_deletion():
		_pockets += 0 if _starting else 1
		_starting = false
		_target = _nearest()
	if hoarder.global_position.distance_to(_last_place) < 0.02:
		_stuck_frames += 1
	_last_place = hoarder.global_position
	var gap := _target.global_position - hoarder.global_position
	if _stuck_frames > 40 and gap.length() > 3.0:
		_stuck_frames = 0
		_detour = FPS * 2
	_detour -= 1
	var way := gap
	if _detour > 0:
		way = gap.cross(Vector3.UP) + Vector3.UP * 12.0
	hoarder.controls.aim(way)
	hoarder.controls.thrust = 1.0 if gap.length() > 1.5 or _detour > 0 else 0.0


func _nearest() -> WaterPocket:
	var best: WaterPocket = _phase.water.pockets()[0]
	for pocket: WaterPocket in _phase.water.pockets():
		var place := _phase.hoarder.global_position
		if (
			pocket.global_position.distance_to(place) < best.global_position.distance_to(place)
			and not pocket.is_queued_for_deletion()
		):
			best = pocket
	return best


func _shop() -> void:
	for index: int in _phase.offer.defs.size():
		if _phase.buy_upgrade(index):
			_bought += 1


## Keeps the lowest object count and memory of the second minute and of the last one. Sounds
## are freed on the audio thread's own clock, so one instant can be hundreds of objects off,
## but a leak lifts the lowest count too.
func _measure() -> void:
	var now := Vector2(
		Performance.get_monitor(Performance.OBJECT_COUNT),
		Performance.get_monitor(Performance.MEMORY_STATIC)
	)
	if _frame >= FPS * 60 and _frame < FPS * 120:
		_early = _early.min(now)
	if _frame >= FPS * 60 * (_minutes - 1):
		_late = _late.min(now)


func _report() -> void:
	print(
		(
			"Soak: %d min, %d runs, %d pockets, %d upgrades, %d chases, %d catches"
			% [_minutes, _phase.clock.runs, _pockets, _bought, _chases, _phase.times_caught]
		)
	)
	print(
		(
			"Objects %d -> %d, memory %.1f -> %.1f MB"
			% [_early.x, _late.x, _early.y / 1e6, _late.y / 1e6]
		)
	)
	var steady := _late.x < _early.x * 1.05 and _late.y < _early.y * 1.05
	var played := _pockets > 0 and _bought > 0 and _chases > 0 and _phase.clock.runs > 1
	if not steady or not played:
		printerr("SOAK FAILED")
	quit(0 if steady and played else 1)
