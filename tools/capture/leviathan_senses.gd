extends CaptureScenario
## What noise shows: a food field before, during and after a pass, a creature, a machine and a
## hoarder's ping, then the same spot with everything silent, and rock by its own rumble.

var _phase: LeviathanPhase


func play() -> void:
	_phase = scene as LeviathanPhase
	for input: PlayerInput in _phase.find_children("*", "PlayerInput", true, false):
		input.active = false
	await wait(2.0)
	await shot("sense_1_start")
	var field := _phase.food.fields[0]
	_place(field.position + Vector3(0, 0, 130))
	await wait(2.0)
	await shot("sense_2_before")
	_swim(true)
	await wait(7.5)
	await shot("sense_3_eating")
	await wait(3.0)
	_place(field.position + Vector3(0, 0, 105))
	await wait(2.0)
	await shot("sense_4_gap")
	var stage := Vector3(0, -90, 0)
	_place(stage)
	_show("Creature", stage + Vector3(-60, 10, -110))
	_show("Machine", Vector3(50, -6, -130))
	_show("DistantHoarder", stage + Vector3(70, -30, -100))
	await wait(0.6)
	await shot("sense_5_makers")
	_swim(false)
	await wait(6.0)
	await shot("sense_6_rumble")


func _place(place: Vector3, way: Vector3 = Vector3.FORWARD) -> void:
	_phase.leviathan.restart(place, way)
	_phase.leviathan.controls.thrust = 0.0
	_phase.leviathan.controls.mouth = false
	_phase.camera_rig.snap()


func _swim(mouth: bool) -> void:
	_phase.leviathan.controls.thrust = 1.0
	_phase.leviathan.controls.mouth = mouth


func _show(called: String, place: Vector3) -> void:
	for child: Node in _phase.get_children():
		if child is NoiseMaker and child.name.begins_with(called):
			var maker := child as NoiseMaker
			maker.position = place
			_phase.bus.make(maker.kind, place, maker.reach, 1.0, maker.get_instance_id())
			return
