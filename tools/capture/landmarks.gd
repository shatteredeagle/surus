extends CaptureScenario
## Takes one frame of each landmark area, lit by a ping, and one looking straight down.


func play() -> void:
	var phase := scene as HoarderPhase
	phase.tuning.hearing_range = 60.0
	phase.tuning.ping_speed = 200.0
	phase.hunter.set_physics_process(false)
	for area: StringName in HoarderWorld.AREAS:
		var center: Vector3 = HoarderWorld.AREAS[area]
		var outward := Vector3(-center.x, 0, -center.z).normalized()
		if outward.is_zero_approx():
			outward = Vector3(0, 0, 1)
		phase.hoarder.global_position = center + outward * 26.0 + Vector3.UP * 5.0
		phase.hoarder.velocity = Vector3.ZERO
		phase.hoarder.controls.aim(-outward)
		await wait(1.6)
		phase.ping()
		await wait(0.5)
		await shot("area_" + area)
	phase.hoarder.controls.aim(Vector3(0, -1, 0.1))
	await wait(4.5)
	await shot("area_looking_down")
