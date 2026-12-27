extends CaptureScenario
## The same spot and the same noises, heard at rest and at full speed.

var _phase: LeviathanPhase


func play() -> void:
	_phase = scene as LeviathanPhase
	for input: PlayerInput in _phase.find_children("*", "PlayerInput", true, false):
		input.active = false
	await wait(2.5)
	var spot := LeviathanWorld.START
	await shot("rush_1_rest")
	_phase.leviathan.restart(spot + Vector3(0, 0, 260), Vector3.FORWARD)
	_phase.camera_rig.snap()
	_phase.leviathan.controls.thrust = 1.0
	while _phase.leviathan.global_position.z > spot.z:
		await wait(0.1)
	await shot("rush_2_fast")
	_phase.leviathan.controls.thrust = 0.0
	await wait(9.0)
	await shot("rush_3_slowed")
	# A far-off ping still outlines rock while swimming fast.
	_phase.leviathan.restart(LeviathanWorld.SPIRES + Vector3(0, -120, 640), Vector3.FORWARD)
	_phase.camera_rig.snap()
	_phase.leviathan.controls.thrust = 0.75
	await wait(9.0)
	var maker := _phase.hoarders[0]
	var place := LeviathanWorld.SPIRES + Vector3(20, -150, 100)
	_phase.bus.make(NoiseEvent.Kind.PING, place, maker.reach, 1.0, maker.get_instance_id())
	await wait(1.4)
	await shot("rush_4_shimmer")
