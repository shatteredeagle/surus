class_name HunterBrain
extends RefCounted
## Decides where a hunter goes. It knows only heard places and touch, so hiding works:
## once you leave the place it heard, it has nothing to follow. The more noise it has heard
## lately, the faster it chases. After a long quiet it rests until something stirs it.

enum State { WANDER, INVESTIGATE, SEARCH, LUNGE, BACK_OFF, REST }

const ARRIVE_DISTANCE := 2.0

var state := State.WANDER
var target := Vector3.ZERO
var recent := RecentNoise.new()

var _tuning: HunterTuning
var _bounds: AABB
var _rng: RandomNumberGenerator
var _interest := 0.0
var _heard_at := Vector3.ZERO
## Place and loudness of the last sound that was too quiet to turn for.
var _newer: Array = []
var _timer := 0.0
var _quiet := 0.0
## Seconds until it wakes. Below zero while nothing has stirred it.
var _waking := -1.0


func _init(tuning: HunterTuning, bounds: AABB, rng: RandomNumberGenerator) -> void:
	_tuning = tuning
	_bounds = bounds
	_rng = rng
	target = _random_place()


## Tells the hunter about a noise it could hear. Interest in the old noise fades, so a newer
## noise soon wins, and a louder one wins at once.
func hear(place: Vector3, loudness: float) -> void:
	recent.add(loudness)
	if state == State.LUNGE or state == State.BACK_OFF:
		return
	if loudness <= _interest:
		_newer = [place, loudness]
		return
	_newer.clear()
	_interest = loudness
	_heard_at = place
	if state != State.REST:
		_investigate()


## Tells the hunter that its prey made a sound somewhere, near or far. That says nothing about
## where, but nothing rests while the sand is restless.
func stir() -> void:
	_quiet = 0.0
	if state == State.REST and _waking < 0.0:
		_waking = _tuning.wake_seconds


## Advances the decision. [param touching] is true while prey is within touch range, and only
## then is [param prey_position] used.
func tick(delta: float, position: Vector3, touching: bool, prey_position: Vector3) -> void:
	_interest *= pow(0.5, delta / _tuning.interest_half_life)
	_timer -= delta
	_quiet += delta
	recent.tick(delta, _tuning.noise_fade)
	if touching and state != State.BACK_OFF:
		state = State.LUNGE
		target = prey_position
		_heard_at = prey_position
		return
	var arrived := position.distance_to(target) < ARRIVE_DISTANCE
	match state:
		State.WANDER:
			if _quiet >= _tuning.rest_after:
				_rest(position)
			elif arrived or _timer <= 0.0:
				_wander()
		State.INVESTIGATE:
			if arrived and not _newer.is_empty():
				_follow_newer()
			elif arrived:
				_search(_tuning.search_seconds)
			elif _timer <= 0.0:
				_wander()
		State.SEARCH:
			if _timer <= 0.0:
				_wander()
			elif arrived:
				target = _place_near(_heard_at, _tuning.search_radius)
		State.LUNGE:
			_search(_tuning.search_seconds)
		State.BACK_OFF:
			if _timer <= 0.0:
				_wander()
		State.REST:
			_tick_rest(delta)


## Called when it caught its prey: it goes away for a while.
func back_off(from: Vector3) -> void:
	state = State.BACK_OFF
	_newer.clear()
	_interest = 0.0
	_timer = _tuning.back_off_seconds
	var best := _random_place()
	for _attempt: int in 4:
		var place := _random_place()
		if place.distance_to(from) > best.distance_to(from):
			best = place
	target = best


## Called when rock blocks the way, so it does not push against a wall forever.
func blocked(position: Vector3) -> void:
	if state == State.WANDER or state == State.BACK_OFF:
		target = _random_place()
	else:
		target = _place_near(position, _tuning.search_radius)
		state = State.SEARCH
		_timer = maxf(_timer, 1.0)


func speed() -> float:
	match state:
		State.INVESTIGATE:
			return lerpf(_tuning.investigate_speed, _tuning.chase_fastest, _urgency())
		State.SEARCH:
			return lerpf(_tuning.wander_speed, _tuning.chase_fastest, _urgency())
		State.LUNGE:
			return maxf(_tuning.lunge_speed, _tuning.chase_fastest * _urgency())
		State.BACK_OFF:
			return _tuning.investigate_speed
		State.REST:
			return 0.0
	return _tuning.wander_speed


func is_resting() -> bool:
	return state == State.REST


## Hurrying is loud, so danger can be heard, and seen, coming.
func dig_loudness() -> float:
	var hurry := inverse_lerp(_tuning.wander_speed, _tuning.chase_fastest, speed())
	return lerpf(_tuning.dig_loudness, 1.0, clampf(hurry, 0.0, 1.0))


func _urgency() -> float:
	return pow(recent.level, _tuning.noise_curve)


func _investigate() -> void:
	state = State.INVESTIGATE
	target = _heard_at
	_timer = _tuning.patience_seconds


## Goes on to the quieter sound it heard on the way, so a noisy trail can be followed.
func _follow_newer() -> void:
	_heard_at = _newer[0]
	_interest = _newer[1]
	_newer.clear()
	_investigate()


func _rest(position: Vector3) -> void:
	state = State.REST
	_interest = 0.0
	_waking = -1.0
	target = position


func _tick_rest(delta: float) -> void:
	if _waking < 0.0:
		return
	_waking -= delta
	if _waking > 0.0:
		return
	if _interest > 0.0:
		_investigate()
	else:
		_wander()


func _search(seconds: float) -> void:
	state = State.SEARCH
	# The old noise led nowhere, so any new sound is worth following, however quiet.
	_interest = 0.0
	_timer = seconds
	target = _place_near(_heard_at, _tuning.search_radius)


func _wander() -> void:
	state = State.WANDER
	_interest = 0.0
	_newer.clear()
	_timer = 20.0
	target = _random_place()


func _random_place() -> Vector3:
	return (
		_bounds.position
		+ Vector3(
			_rng.randf() * _bounds.size.x,
			_rng.randf() * _bounds.size.y,
			_rng.randf() * _bounds.size.z
		)
	)


func _place_near(place: Vector3, radius: float) -> Vector3:
	var offset := Vector3(_rng.randfn(), _rng.randfn() * 0.5, _rng.randfn()).limit_length(1.0)
	return (place + offset * radius).clamp(_bounds.position, _bounds.end)
