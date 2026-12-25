extends CaptureScenario
## Flies the hoarder past the main things to look at and takes a frame of each.


func _init() -> void:
	name = "HoarderTour"


func play() -> void:
	var phase := scene as HoarderPhase
	phase.hud.show()
	await wait(0.4)
	await shot("01_dark")
	phase.ping()
	await wait(0.45)
	await shot("02_ping_front")
	await wait(0.8)
	await shot("03_echo")
	await wait(3.2)
	await shot("04_faded")

	var pocket := phase.water.pockets()[0]
	phase.hoarder.controls.aim(pocket.global_position - phase.hoarder.global_position)
	await wait(1.0)
	phase.ping()
	await wait(0.8)
	await shot("05_water")

	phase.hunter.global_position = phase.hoarder.global_position + phase.hoarder.heading * 13.0
	phase.ping()
	await wait(0.4)
	await shot("06_hunter")
	phase.toggle_listening()
	await wait(0.6)
	await shot("07_listening")
	phase.toggle_listening()

	phase.hunter.global_position = Vector3(60, -35, 60)
	phase.hoarder.global_position = Vector3(0, -3.0, 40)
	phase.hoarder.controls.aim(Vector3(0, 0.45, -1))
	phase.hoarder.controls.thrust = 0.5
	await wait(2.0)
	await shot("08_near_surface")

	phase.hoarder.controls.thrust = 0.0
	phase.hoarder.global_position = Vector3(0, -34, 40)
	phase.hoarder.controls.aim(Vector3(0, 0.1, -1))
	await wait(1.5)
	phase.ping()
	await wait(0.9)
	await shot("09_deep_spires")
	phase.toggle_tuning()
	await wait(0.2)
	await shot("10_tuning")

	phase.hud.show_controls("DualSense Wireless Controller")
	phase.panel.move_selection(2)
	await wait(0.2)
	await shot("11_controller")
