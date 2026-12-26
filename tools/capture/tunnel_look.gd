extends CaptureScenario
## Shows a loose tunnel by its own creak, by a ping, from the side and closed.

var _phase: HoarderPhase


func _init() -> void:
	name = "TunnelLook"


func play() -> void:
	_phase = scene as HoarderPhase
	_phase.hud.show()
	_phase.hunter.set_physics_process(false)
	_phase.hunter.global_position = Vector3(0, -500, 0)
	await wait(0.3)
	var tunnel := _phase.hazards.tunnels()[0].global_position
	await _hold(tunnel + Vector3(0, 0, 24), tunnel, 6.0)
	_phase.hazards.tunnels()[0]._until_creak = 0.0
	await wait(0.4)
	await shot("01_creak_only")
	_phase.hazard_tuning.tunnel_loudness = 9.0
	_phase.ping()
	await wait(0.8)
	await shot("02_ping_front")
	await _hold(tunnel + Vector3(-22, 4, 20), tunnel, 1.5)
	_phase.ping()
	await wait(0.8)
	await shot("03_ping_side")
	await _hold(tunnel + Vector3(0, 0, 11), tunnel, 1.5)
	_phase.hazard_tuning.tunnel_loudness = 0.6
	_phase.ping()
	await wait(0.6)
	await shot("04_ping_mouth")
	await wait(1.2)
	_phase.ping()
	await wait(0.6)
	await shot("05_closed")


func _hold(from: Vector3, at: Vector3, seconds: float) -> void:
	_phase.hoarder.controls.thrust = 0.0
	_phase.hoarder.controls.aim(at - from)
	_phase.hoarder.velocity = Vector3.ZERO
	_phase.hoarder.global_position = from
	await wait(seconds)
