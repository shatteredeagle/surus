extends CaptureScenario
## Takes a frame of each hazard.

var _phase: HoarderPhase


func _init() -> void:
	name = "HazardsTour"


func play() -> void:
	_phase = scene as HoarderPhase
	_phase.hud.show()
	_phase.hunter.set_physics_process(false)
	_phase.hunter.global_position = Vector3(0, -500, 0)
	await wait(0.3)
	var patch := _phase.hazards.ringing()[0].global_position
	await _look(patch + Vector3(0, 0, 11), patch, "01_ringing_pinged", true)
	await _look(patch, patch + Vector3.FORWARD, "02_ringing_inside", false)
	await _look(Vector3(-12, -14, -46), Vector3(-26, -14, -48), "03_wall_on", true)
	_phase.hazard_tuning.walls_on = false
	await _look(Vector3(-12, -14, -46), Vector3(-26, -14, -48), "04_wall_off", true)
	_phase.hazard_tuning.walls_on = true
	await _look(Vector3(-28, -20, 22), Vector3(-28, -20, 4), "05_clay_pinged", true)
	await _look(Vector3(-28, -20, 4), Vector3(-28, -20, -20), "06_clay_inside", true)
	await _look(Vector3(-38, -10, -8), Vector3(-50, -11, 0), "07_current_pinged", true)
	await _look(Vector3(-50, -11, -20), Vector3(-50, -11, 30), "08_current_inside", true)
	_phase.hoarder.controls.aim(Vector3.BACK)
	_phase.hoarder.global_position = Vector3(-50, -11, -28)
	await wait(5.5)
	_phase.hoarder.global_position = Vector3(-50, -11, -28)
	await wait(0.9)
	await shot("08b_current_carried")
	_phase.hoarder.global_position = Vector3(-47, -11, -28)
	await wait(0.6)
	await shot("08c_current_edge")
	await _look(Vector3(-32, -14, 42.5), Vector3(-32, -14, 28), "09_tunnel", true)
	_phase.dash()
	_phase.hoarder.velocity = Vector3.ZERO
	await wait(1.4)
	_phase.ping()
	await wait(0.6)
	await shot("10_tunnel_closed")
	await _look(Vector3(20, -13, 15), Vector3(20, -18, 6), "11_shelf", true)
	var sereth := _phase.hazards.sereth()[0].global_position
	await _look(sereth + Vector3(0, 0, 18), sereth, "12_sereth", true)
	_phase.toggle_tuning()
	await wait(0.2)
	await shot("13_panel")


func _look(from: Vector3, at: Vector3, title: String, ping: bool) -> void:
	_phase.hoarder.controls.thrust = 0.0
	_phase.hoarder.controls.aim(at - from)
	for _step: int in 12:
		_phase.hoarder.velocity = Vector3.ZERO
		_phase.hoarder.global_position = from
		await wait(0.1)
	if ping:
		_phase.ping()
	else:
		_phase.hoarder.controls.thrust = 0.3
	for _step: int in 7:
		_phase.hoarder.velocity = Vector3.ZERO
		if ping:
			_phase.hoarder.global_position = from
		await wait(0.1)
	await shot(title)
