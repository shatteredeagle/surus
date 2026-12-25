extends CaptureScenario
## Shows a hunter hurrying, resting, and resting beside the hoarder.


func _init() -> void:
	name = "HunterRipples"


func play() -> void:
	var phase := scene as HoarderPhase
	phase.hud.show()
	var hunter := phase.hunter
	var ahead := phase.hoarder.heading
	hunter.global_position = phase.hoarder.global_position + ahead * 26.0
	await wait(4.0)
	await shot("01_wandering")
	hunter.global_position = phase.hoarder.global_position + ahead * 26.0
	phase.dash()
	await wait(0.9)
	await shot("02_after_dash")
	for index: int in 3:
		await wait(0.25)
		await shot("03_hurrying_%d" % index)

	phase.hunter_tuning.rest_after = 0.5
	phase.hunter_tuning.water_lost = 0.0
	hunter.global_position = phase.hoarder.global_position + phase.hoarder.heading * 40.0
	await wait(20.0)
	hunter.global_position = phase.hoarder.global_position + phase.hoarder.heading * 12.0
	await wait(1.0)
	await shot("04_resting_unseen")
	phase.ping()
	await wait(0.7)
	await shot("05_resting_pinged")
	await wait(1.6)
	await shot("06_awake")
	hunter.global_position = phase.hoarder.global_position + Vector3(0, 40, 0)
	phase.toggle_tuning()
	phase.panel.move_selection(9)
	await wait(0.3)
	await shot("07_tuning")
