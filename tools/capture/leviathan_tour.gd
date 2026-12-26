extends CaptureScenario
## The leviathan at rest, cruising, in mid-turn, between arches, beside rock and by the surface.

var _phase: LeviathanPhase


func play() -> void:
	_phase = scene as LeviathanPhase
	for input: PlayerInput in _phase.find_children("*", "PlayerInput", true, false):
		input.active = false
	await wait(0.5)
	await shot("lev_1_rest")
	_phase.leviathan.controls.thrust = 1.0
	await wait(5.0)
	await shot("lev_2_cruise")
	for step: int in 40:
		_phase.leviathan.controls.yaw += 0.04
		await wait(0.1)
	await shot("lev_3_turn")
	await _swim_from(LeviathanWorld.ARCHES + Vector3(0, 0, 150), Vector3.FORWARD, 5.0)
	await shot("lev_4_arches")
	await _swim_from(LeviathanWorld.SPIRES + Vector3(0, -170, 340), Vector3.FORWARD, 4.0)
	await shot("lev_5_spires")
	await _swim_from(Vector3(0, -60, 0), Vector3(0, 0.5, -1), 5.0)
	await shot("lev_6_surface")


func _swim_from(place: Vector3, way: Vector3, seconds: float) -> void:
	_phase.leviathan.restart(place, way)
	_phase.camera_rig.snap()
	await wait(seconds)
