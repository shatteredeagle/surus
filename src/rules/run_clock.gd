class_name RunClock
extends RefCounted
## One hoarder run: energy that always runs out, and the water found so far. Water is only
## safe once the run ends. The total for the whole life never goes down.

signal ended(found: float)

var energy := 0.0
var found := 0.0
var seconds := 0.0
## Catches that will still cost nothing on this run.
var hits_left := 0
## Runs begun in this life, with the present one.
var runs := 0
## All water brought home in this life. Spending does not lower it.
var life_total := 0.0

var _tuning: RunTuning
var _running := false


func _init(tuning: RunTuning) -> void:
	_tuning = tuning


func start(toughness: int = 0) -> void:
	hits_left = toughness
	energy = _tuning.full_energy
	found = 0.0
	seconds = 0.0
	runs += 1
	_running = true


func is_running() -> bool:
	return _running


func energy_share() -> float:
	return clampf(energy / maxf(_tuning.full_energy, 0.01), 0.0, 1.0)


func drain_rate() -> float:
	return _tuning.drain_at_start + _tuning.drain_growth * seconds


func tick(delta: float) -> void:
	if not _running:
		return
	energy -= drain_rate() * delta
	seconds += delta
	if energy > 0.0:
		return
	energy = 0.0
	_running = false
	life_total += found
	ended.emit(found)


func drink(water: float) -> void:
	if not _running:
		return
	found += water
	energy = minf(energy + water * _tuning.energy_per_water, _tuning.full_energy)


## Uses up one free catch, or returns false when there is none.
func absorb_hit() -> bool:
	if hits_left <= 0:
		return false
	hits_left -= 1
	return true


## Takes a share of the water found on this run, and returns how much was lost.
func lose_share(share: float) -> float:
	var lost := found * clampf(share, 0.0, 1.0)
	found -= lost
	return lost
