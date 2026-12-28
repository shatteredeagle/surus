extends CaptureScenario
## The smallest and the largest body at the same place, with the mouth open.

var _phase: LeviathanPhase


func play() -> void:
	_phase = scene as LeviathanPhase
	for input: PlayerInput in _phase.find_children("*", "PlayerInput", true, false):
		input.active = false
	var leviathan := _phase.leviathan
	for size: float in [1.0, 1.7, 2.5]:
		_phase.hunger.size = size
		_phase.hunger.energy = _phase.hunger.reserve() * 0.7
		leviathan.restart(LeviathanWorld.START, Vector3.FORWARD)
		leviathan.grow_to(size)
		leviathan.controls.thrust = 0.6
		leviathan.controls.mouth = true
		_phase.food.fields[0].food.center = LeviathanWorld.START + Vector3(0, 0, -110)
		await wait(4.5)
		await shot("grow_%.1f" % size)
