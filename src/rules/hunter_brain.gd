class_name HunterBrain
extends RefCounted
## Decides where a hunter goes. It knows only heard places and touch, so hiding works:
## once you leave the place it heard, it has nothing to follow.

enum State { WANDER, INVESTIGATE, SEARCH, LUNGE, BACK_OFF }

const ARRIVE_DISTANCE := 2.0

var state := State.WANDER
var target := Vector3.ZERO

var _tuning: HunterTuning
var _bounds: AABB
var _rng: RandomNumberGenerator
var _interest := 0.0
var _heard_at := Vector3.ZERO
var _timer := 0.0


func _init(tuning: HunterTuning, bounds: AABB, rng: RandomNumberGenerator) -> void:
	_tuning = tuning
	_bounds = bounds
	_rng = rng
	target = _random_place()


## Tells the hunter about a noise it could hear. Interest in the old noise fades, so a newer
## noise soon wins, and a louder one wins at once.
func hear(place: Vector3, loudness: float) -> void:
	if state == State.LUNGE or state == State.BACK_OFF or loudness <= _interest:
		return
	_interest = loudness
	_heard_at = place
	target = place
	_timer = _tuning.patience_seconds
	state = State.INVESTIGATE


## Advances the decision. [param touching] is true while prey is within touch range, and only
## then is [param prey_position] used.
func tick(delta: float, position: Vector3, touching: bool, prey_position: Vector3) -> void:
	_interest *= pow(0.5, delta / _tuning.interest_half_life)
	_timer -= delta
	if touching and state != State.BACK_OFF:
		state = State.LUNGE
		target = prey_position
		_heard_at = prey_position
		return
	var arrived := position.distance_to(target) < ARRIVE_DISTANCE
	match state:
		State.WANDER:
			if arrived or _timer <= 0.0:
				_wander()
		State.INVESTIGATE:
			if arrived:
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


## Called when it caught its prey: it goes away for a while.
func back_off(from: Vector3) -> void:
	state = State.BACK_OFF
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
		State.INVESTIGATE, State.BACK_OFF:
			return _tuning.investigate_speed
		State.LUNGE:
			return _tuning.lunge_speed
	return _tuning.wander_speed


func _search(seconds: float) -> void:
	state = State.SEARCH
	_timer = seconds
	target = _place_near(_heard_at, _tuning.search_radius)


func _wander() -> void:
	state = State.WANDER
	_interest = 0.0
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
