class_name BotPlayer
extends RefCounted
## Plays the hoarder phase the way one style of player would, and counts what happens to it.

const FEELER := 5.0
const ARRIVED := 1.5
## Longest time it tries for one place before it gives up.
const PATIENCE := 25.0

var counts: Dictionary[StringName, float] = {
	&"water": 0.0,
	&"caught": 0.0,
	&"chased_seconds": 0.0,
	&"stuck_seconds": 0.0,
	&"ghosts": 0.0,
	&"rings": 0.0,
	&"loud_echoes": 0.0,
	&"collapses": 0.0,
	&"ringing_seconds": 0.0,
	&"clay_seconds": 0.0,
	&"current_seconds": 0.0,
	&"upgrades": 0.0,
	&"runs": 0.0,
	&"run_seconds": 0.0,
	&"banked": 0.0,
}

var _phase: HoarderPhase
var _style: BotStyle
var _memory := BotMemory.new()
var _rng := RandomNumberGenerator.new()
var _until_ping := 0.0
var _until_glance := 0.0
var _goal := Vector3.INF
var _goal_is_water := false
var _goal_seconds := 0.0
var _still_seconds := 0.0
var _detour_seconds := 0.0
var _detour := Vector3.ZERO
var _check_seconds := 0.0
var _check_place := Vector3.ZERO
var _tunnels_closed := 0


func setup(phase: HoarderPhase, style: BotStyle, play_seed: int) -> void:
	_phase = phase
	_style = style
	_rng.seed = play_seed
	_until_ping = 0.5
	_check_place = HoarderWorld.START
	phase.bus.noise_made.connect(_on_noise)
	phase.water.drained.connect(func(amount: float) -> void: counts[&"water"] += amount)
	phase.hazards.ghost_touched.connect(func() -> void: counts[&"ghosts"] += 1)


func tick(delta: float) -> void:
	if not _phase.clock.is_running():
		_shop_and_go_again()
		return
	var place := _phase.hoarder.global_position
	_memory.tick(delta)
	_count(delta)
	var in_danger := _memory.is_hunter_near(place, _style.flee_range)
	_until_ping -= delta
	if _until_ping <= 0.0 and not (in_danger and _style.hides) and _phase.ping():
		_until_ping = _style.ping_seconds
		_look(place)
	_glance(place, delta)
	var way := _wanted_way(place, delta, in_danger)
	if _style.avoids_ringing:
		way = _memory.around_ringing(place, way, _phase.hazard_tuning.ringing_radius)
	way = _around_rock(place, way, delta)
	_phase.hoarder.controls.aim(way)
	var draining := _is_draining(place)
	_phase.hoarder.controls.thrust = 0.0 if draining and not in_danger else _style.thrust
	if (_style.dashes_always and not draining) or (_style.dashes_to_flee and in_danger):
		_phase.dash()


## Buys what it can from left to right, and forgets where the water was.
func _shop_and_go_again() -> void:
	counts[&"runs"] += 1
	counts[&"run_seconds"] += _phase.clock.seconds
	counts[&"banked"] = _phase.clock.life_total
	for index: int in _phase.offer.defs.size():
		if _phase.buy_upgrade(index):
			counts[&"upgrades"] += 1
	_phase.start_run()
	_memory = BotMemory.new()
	_goal = Vector3.INF
	_goal_is_water = false
	_still_seconds = 0.0
	_detour_seconds = 0.0
	_check_place = HoarderWorld.START


func _wanted_way(place: Vector3, delta: float, in_danger: bool) -> Vector3:
	if in_danger:
		_goal = Vector3.INF
		var away := place - _memory.hunter_place()
		return away if away.length() > 0.1 else Vector3.FORWARD
	_goal_seconds += delta
	var arrived := _goal != Vector3.INF and place.distance_to(_goal) < ARRIVED
	if _goal_is_water and arrived and not _is_draining(place):
		# Drained, or a ghost that fell apart.
		_memory.forget_water(_goal)
		_goal = Vector3.INF
	elif arrived and not _goal_is_water:
		_goal = Vector3.INF
	if _goal_seconds > PATIENCE:
		_memory.forget_water(_goal)
		_goal = Vector3.INF
	var known: Variant = _memory.nearest_water(place)
	if known != null and (not _goal_is_water or _goal == Vector3.INF):
		_set_goal(known as Vector3, true)
	elif _goal == Vector3.INF:
		var limits := HoarderWorld.bounds().grow(-6.0)
		var share := Vector3(_rng.randf(), _rng.randf(), _rng.randf())
		_set_goal(limits.position + share * limits.size, false)
	return _goal - place


func _set_goal(place: Vector3, is_water: bool) -> void:
	_goal = place
	_goal_is_water = is_water
	_goal_seconds = 0.0


func _is_draining(place: Vector3) -> bool:
	return _phase.water.pockets().any(
		func(pocket: WaterPocket) -> bool: return pocket.touches(place)
	)


## Slides along rock it bumps into, and turns aside for a while when it has not moved.
func _around_rock(place: Vector3, way: Vector3, delta: float) -> Vector3:
	_detour_seconds -= delta
	_check_seconds += delta
	if _check_seconds >= 1.0:
		var moved := place.distance_to(_check_place)
		var trying := _phase.hoarder.controls.thrust > 0.0
		_still_seconds = _still_seconds + 1.0 if moved < 0.5 and trying else 0.0
		if _still_seconds >= 1.0:
			counts[&"stuck_seconds"] += 1.0
			_detour_seconds = 2.0
			_detour = Vector3(_rng.randfn(), _rng.randfn(), _rng.randfn()).normalized() * FEELER
		_check_seconds = 0.0
		_check_place = place
	if _detour_seconds > 0.0:
		return _detour
	var reach := minf(way.length(), FEELER)
	var hit := _ray(place, place + way.normalized() * reach)
	if hit.is_empty():
		return way
	var normal: Vector3 = hit[&"normal"]
	var along := way.normalized().slide(normal)
	if along.length() < 0.1:
		along = normal.cross(Vector3.UP if absf(normal.y) < 0.9 else Vector3.RIGHT)
	return (along.normalized() + normal * 0.4) * FEELER


## Notices glowing water that no rock hides.
func _glance(place: Vector3, delta: float) -> void:
	_until_glance -= delta
	var reach := _phase.stats.glow_reach()
	if reach <= 0.0 or _until_glance > 0.0:
		return
	_until_glance = 0.5
	for pocket: WaterPocket in _phase.water.pockets():
		var at := pocket.global_position
		if place.distance_to(at) < reach * 0.8 and _ray(place, at).is_empty():
			_memory.see_water(at)


## Remembers what the ping it just sent lights up.
func _look(place: Vector3) -> void:
	var reach := _phase.stats.ping_reach() * _phase.hazards.muffling(place)
	var bright := reach * WaterPocket.REACH_SCALE
	for pocket: WaterPocket in _phase.water.pockets():
		if _shows(place, pocket.global_position, bright):
			_memory.see_water(pocket.global_position)
	if _phase.hazard_tuning.sereth_on:
		for pocket: SerethPocket in _phase.hazards.sereth():
			for ghost: EchoBody in pocket.ghosts():
				if ghost.visible and _shows(place, ghost.global_position, bright):
					_memory.see_water(ghost.global_position)
	if _phase.hazard_tuning.ringing_on:
		for patch: EchoBody in _phase.hazards.ringing():
			if _shows(place, patch.global_position, reach):
				_memory.see_ringing(patch.global_position)
	if _shows(place, _phase.hunter.global_position, reach):
		_memory.notice_hunter(_phase.hunter.global_position)


func _shows(from: Vector3, to: Vector3, reach: float) -> bool:
	return (
		from.distance_to(to) < reach
		and _phase.hazards.passage(from, to) == 1.0
		and _ray(from, to).is_empty()
	)


func _ray(from: Vector3, to: Vector3) -> Dictionary:
	var query := PhysicsRayQueryParameters3D.create(from, to, Layers.ROCK)
	return _phase.get_world_3d().direct_space_state.intersect_ray(query)


func _on_noise(noise: NoiseEvent) -> void:
	match noise.kind:
		NoiseEvent.Kind.RING:
			counts[&"rings"] += 1
		NoiseEvent.Kind.ECHO:
			counts[&"loud_echoes"] += 1
	if noise.maker_id != _phase.hunter.get_instance_id():
		return
	var place := _phase.hoarder.global_position
	if _phase.bus.loudness_at(noise, place, _phase.stats.hearing()) > 0.0:
		_memory.notice_hunter(noise.position)


func _count(delta: float) -> void:
	counts[&"caught"] = _phase.times_caught
	var state := _phase.hunter.brain.state
	if state == HunterBrain.State.INVESTIGATE or state == HunterBrain.State.LUNGE:
		counts[&"chased_seconds"] += delta
	match _phase.hazards.sand:
		HazardField.Sand.RINGING:
			counts[&"ringing_seconds"] += delta
		HazardField.Sand.CLAY:
			counts[&"clay_seconds"] += delta
		HazardField.Sand.CURRENT:
			counts[&"current_seconds"] += delta
	var closed := 0
	for tunnel: LooseTunnel in _phase.hazards.tunnels():
		closed += int(tunnel.is_closed())
	counts[&"collapses"] += maxi(closed - _tunnels_closed, 0)
	_tunnels_closed = closed
