extends CaptureScenario
## Water behind a spire and against the surface from below, without the glow, with it, and
## with hunters glowing too. Then the offer and the toughness display.

var _phase: HoarderPhase


func _init() -> void:
	name = "GlowLook"


func play() -> void:
	_phase = scene as HoarderPhase
	_phase.hud.show()
	_phase.hunter.set_physics_process(false)
	await wait(0.3)
	var spire := _spire()
	var way := HoarderWorld.AREAS[&"ring_of_spires"].direction_to(spire)
	for glowing: bool in [false, true]:
		var mark := "glow" if glowing else "plain"
		_phase.tuning.glow_always = glowing
		_phase.water.pockets()[0].global_position = spire + way * 7.0
		_phase.hunter.global_position = Vector3(0, -500, 0)
		await _hold(spire - way * 9.0, way)
		await shot("%s_1_behind_rock" % mark)
		_phase.water.pockets()[0].global_position = Vector3(0, -6, 30)
		await _hold(Vector3(0, -20, 38), Vector3(0, 1.2, -1))
		await shot("%s_2_from_below" % mark)
	_phase.tuning.glow_hunters = true
	_phase.hunter.set_physics_process(true)
	_phase.hunter.global_position = Vector3(4, -14, 28)
	await _hold(Vector3(0, -16, 40), Vector3.FORWARD)
	await shot("glow_3_hunter")
	for def: UpgradeDef in _phase.shop.defs:
		_phase.shop.earn(_phase.shop.cost(def))
		_phase.shop.buy(def)
	_phase.clock.found = 40.0
	_phase.clock.energy = 0.01
	await wait(1.2)
	await shot("offer")
	_phase.start_run()
	await wait(0.5)
	await shot("next_run")


## A spire, found by looking round from the middle of their ring.
func _spire() -> Vector3:
	var from := HoarderWorld.AREAS[&"ring_of_spires"]
	for step: int in 90:
		var way := Vector3.FORWARD.rotated(Vector3.UP, TAU * step / 90.0)
		var query := PhysicsRayQueryParameters3D.create(from, from + way * 25.0, Layers.ROCK)
		var hit := _phase.get_world_3d().direct_space_state.intersect_ray(query)
		if not hit.is_empty():
			return hit[&"position"]
	return from


func _hold(place: Vector3, way: Vector3) -> void:
	_phase.hoarder.velocity = Vector3.ZERO
	_phase.hoarder.global_position = place
	_phase.hoarder.controls.aim(way)
	_phase.camera_rig.snap()
	await wait(1.6)
