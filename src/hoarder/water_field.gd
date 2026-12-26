class_name WaterField
extends Node3D
## Keeps a set number of water pockets in the sand. A drained one comes back somewhere the
## hoarder's ping cannot reach.

signal drained(amount: float)

const DRAIN_NOISE_SECONDS := 0.45

## Asked whether something else is at a place already. Unset means nothing is.
var is_taken := Callable()

var _bus: NoiseBus
var _stats: HoarderStats
var _hoarder: Hoarder
var _material: Material
var _rng: RandomNumberGenerator
var _pockets: Array[WaterPocket] = []
var _until_noise := 0.0


func setup(
	bus: NoiseBus,
	stats: HoarderStats,
	hoarder: Hoarder,
	material: Material,
	rng: RandomNumberGenerator
) -> void:
	_bus = bus
	_stats = stats
	_hoarder = hoarder
	_material = material
	_rng = rng


func pockets() -> Array[WaterPocket]:
	return _pockets


## Takes all water away. New pockets come with the next step, near the hoarder's new place.
func refill() -> void:
	for pocket: WaterPocket in _pockets:
		pocket.queue_free()
	_pockets.clear()


func _physics_process(delta: float) -> void:
	# Filled here and not in setup, because placing needs the physics world to know the rocks.
	while _pockets.size() < _stats.tuning.pocket_count:
		var first_fill := _pockets.size() < 2
		_add_pocket(12.0 if first_fill else _out_of_sight())
	_until_noise -= delta
	for pocket: WaterPocket in _pockets:
		pocket.glow(_stats.glow_at(pocket.global_position.distance_to(_hoarder.global_position)))
	for pocket: WaterPocket in _pockets:
		if pocket.touches(_hoarder.global_position):
			_drain(pocket, delta)
			return


func _drain(pocket: WaterPocket, delta: float) -> void:
	var tuning := _stats.tuning
	drained.emit(pocket.drain(tuning.drain_per_second * delta))
	if _until_noise <= 0.0:
		_until_noise = DRAIN_NOISE_SECONDS
		_bus.make(
			NoiseEvent.Kind.DRAIN,
			pocket.global_position,
			tuning.drain_reach,
			tuning.drain_loudness,
			_hoarder.get_instance_id()
		)


func _add_pocket(away_from_hoarder: float) -> void:
	var pocket := WaterPocket.new()
	add_child(pocket)
	pocket.setup(_stats.tuning.pocket_water, _material)
	pocket.global_position = _free_place(away_from_hoarder)
	pocket.emptied.connect(_on_emptied, CONNECT_DEFERRED)
	_pockets.append(pocket)


## Farther than any ping could show it from where the hoarder is now.
func _out_of_sight() -> float:
	return _stats.ping_reach() * WaterPocket.REACH_SCALE + WaterPocket.RADIUS


func _on_emptied(pocket: WaterPocket) -> void:
	_pockets.erase(pocket)
	pocket.queue_free()


## Finds sand with no rock in it, far enough from the hoarder and not next to other water.
## If upgrades make "far enough" impossible, the farthest place tried is used.
func _free_place(away: float) -> Vector3:
	var limits := HoarderWorld.bounds()
	var best := limits.get_center()
	var best_distance := -1.0
	for _attempt: int in 80:
		var place := (
			limits.position + Vector3(_rng.randf(), _rng.randf() * 0.9, _rng.randf()) * limits.size
		)
		if not _is_clear(place):
			continue
		var distance := place.distance_to(_hoarder.global_position)
		if distance > away:
			return place
		if distance > best_distance:
			best = place
			best_distance = distance
	return best


func _is_clear(place: Vector3) -> bool:
	if is_taken.is_valid() and is_taken.call(place, WaterPocket.RADIUS + 1.0):
		return false
	for pocket: WaterPocket in _pockets:
		if pocket.global_position.distance_to(place) < 14.0:
			return false
	var query := PhysicsShapeQueryParameters3D.new()
	var ball := SphereShape3D.new()
	ball.radius = WaterPocket.RADIUS + 0.8
	query.shape = ball
	query.transform = Transform3D(Basis.IDENTITY, place)
	query.collision_mask = Layers.ROCK
	return get_world_3d().direct_space_state.intersect_shape(query, 1).is_empty()
