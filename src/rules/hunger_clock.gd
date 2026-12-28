class_name HungerClock
extends RefCounted
## The leviathan's hunger. Energy falls all the time: faster with speed, with size and with
## age. Food only buys time, because the reserve also shrinks with age and is gone at the
## longest life.

signal starved(seconds: float)

## How sharply the reserve shrinks at the end. High, so that a young body hardly notices.
const AGEING := 4.0

var energy := 0.0
var size := 1.0
var seconds := 0.0

var _tuning: HungerTuning
var _running := false


func _init(tuning: HungerTuning) -> void:
	_tuning = tuning


## Seconds a life lasts on a route, without a scene. Each leg is its length in seconds, its
## share of top speed, and the food eaten at its end. After the last leg the leviathan swims
## on at the same speed and finds nothing.
static func life_expectancy(
	tuning: HungerTuning, route: Array[Vector3], body_size: float = 1.0, step: float = 1.0 / 60.0
) -> float:
	var clock := HungerClock.new(tuning)
	clock.start(body_size)
	var pace := 0.0
	for leg: Vector3 in route:
		pace = leg.y
		for _tick: int in roundi(leg.x / step):
			clock.tick(step, pace)
		clock.eat(leg.z)
	while clock.is_running():
		clock.tick(step, pace)
	return clock.seconds


func start(body_size: float = 1.0) -> void:
	size = body_size
	seconds = 0.0
	_running = true
	energy = reserve()


func is_running() -> bool:
	return _running


## The most energy the body can hold now.
func reserve() -> float:
	var age := clampf(seconds / maxf(_tuning.longest_life, 0.01), 0.0, 1.0)
	return _tuning.full_energy * size * (1.0 - pow(age, AGEING))


## What a new body of size 1 can hold.
func full_at_start() -> float:
	return maxf(_tuning.full_energy, 0.01)


## Energy left as a share of what the body can hold.
func share() -> float:
	return clampf(energy / maxf(reserve(), 0.01), 0.0, 1.0)


## Energy lost each second at a share of top speed.
func drain_rate(speed_share: float) -> float:
	var effort := _tuning.drain_at_rest + _tuning.drain_at_speed * speed_share * speed_share
	return effort * pow(size, _tuning.size_power) * (1.0 + _tuning.drain_growth * seconds)


func tick(delta: float, speed_share: float) -> void:
	if not _running:
		return
	# The drain halfway through the step, so that long and short steps agree.
	seconds += delta * 0.5
	energy -= drain_rate(speed_share) * delta
	seconds += delta * 0.5
	energy = minf(energy, reserve())
	if energy > 0.0:
		return
	energy = 0.0
	_running = false
	starved.emit(seconds)


## Returns the food that no longer fitted.
func eat(food: float) -> float:
	if not _running:
		return 0.0
	var wanted := energy + maxf(food, 0.0)
	energy = minf(wanted, reserve())
	return wanted - energy
