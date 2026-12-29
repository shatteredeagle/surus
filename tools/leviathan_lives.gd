extends SceneTree
## Lives a few leviathan lives with scripted players, faster than real time, and prints how
## long each lasted. The listener swims to the best food it can hear, and the blind one goes
## straight ahead. Fails if listening does not pay.
## Usage: tools/leviathan_lives.sh [lives] [thrust] [pause] [small]
## With "pause" the listener slows down to choose its next meal, and only then swims on.
## With "small" it shuts its mouth at three quarters full, so it hardly grows.

const SCENE := "res://src/leviathan/leviathan_phase.tscn"

var _phase: LeviathanPhase
var _lives := 3
var _thrust := 0.75
var _pausing := false
var _staying_small := false
var _done := 0
var _listening := true
var _seconds: Dictionary[bool, Array] = {true: [], false: []}
var _goal: MoteField
var _left_at: Dictionary[MoteField, float] = {}
var _slowest := 0.0


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() > 0:
		_lives = maxi(args[0].to_int(), 1)
	if args.size() > 1:
		_thrust = args[1].to_float()
	_pausing = args.has("pause")
	_staying_small = args.has("small")
	_phase = (load(SCENE) as PackedScene).instantiate() as LeviathanPhase
	_phase.player_controlled = false
	root.add_child(_phase)


func _physics_process(_delta: float) -> bool:
	if not _phase.is_node_ready():
		return false
	_slowest = maxf(_slowest, Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS))
	if not _phase.hunger.is_running():
		return _finish_life()
	var leviathan := _phase.leviathan
	leviathan.controls.mouth = not _staying_small or _phase.hunger.share() < 0.75
	var choosing := _listening and _pausing and _goal == null
	leviathan.controls.thrust = 0.1 if choosing else _thrust
	if _listening:
		_seek()
	else:
		# A new random way every 12 seconds.
		var leg := floori(_phase.hunger.seconds / 12.0) + _done * 100
		leviathan.controls.yaw = rand_from_seed(leg)[0] % 628 / 100.0
	return false


func _seek() -> void:
	var here := _phase.leviathan.global_position
	var now := _phase.hunger.seconds
	if _goal != null and here.distance_to(_goal.position) < 15.0:
		_left_at[_goal] = now
		_goal = null
	var quiet := _phase.ears.speed_share_left() > 0.85 or now < 1.0
	if _goal == null and (quiet or not _pausing):
		_goal = _best_heard(here, now)
	if _goal != null:
		_phase.leviathan.controls.aim(here.direction_to(_goal.position))


func _best_heard(here: Vector3, now: float) -> MoteField:
	var best: MoteField = null
	var highest := 0.0
	for field: MoteField in _phase.food.fields:
		var loudness := field.food.loudness(_phase.field.now)
		var gap := here.distance_to(field.position)
		if gap > _phase.food_tuning.hum_reach * loudness * _phase.ears.hearing():
			continue
		if _left_at.has(field) and now - _left_at[field] < 40.0:
			continue
		var worth := loudness * loudness / (gap + 60.0)
		if worth > highest:
			highest = worth
			best = field
	return best


func _finish_life() -> bool:
	_seconds[_listening].append(_phase.hunger.seconds)
	print(
		(
			"%s: %d seconds, %d motes, size %.1f"
			% [
				"Listening" if _listening else "Blind",
				_phase.hunger.seconds,
				_phase.eaten,
				_phase.hunger.size
			]
		)
	)
	_done += 1
	if _done == _lives * 2:
		return _report()
	_listening = _done < _lives
	_goal = null
	_left_at.clear()
	_phase.live_again()
	return false


func _report() -> bool:
	var heard := _average(_seconds[true])
	var blind := _average(_seconds[false])
	print(
		(
			"Lives: listening %d seconds, blind %d. Slowest step %.1f ms"
			% [heard, blind, _slowest * 1000.0]
		)
	)
	if heard < blind * 1.3 or heard > _phase.hunger_tuning.longest_life:
		print("LIVES FAILED: listening should clearly pay")
		quit(1)
	return true


func _average(values: Array) -> float:
	var total := 0.0
	for value: float in values:
		total += value
	return total / maxf(values.size(), 1.0)
