class_name CaptureScenario
extends Node
## Base for scripted play used in captures. Override [method play].

var capture: Node
var scene: Node


func play() -> void:
	await wait(0.5)
	await shot("start")


## Waits in game time, which stays exact because captures run at a fixed frame rate.
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, true, true).timeout


func shot(shot_name: String) -> void:
	await capture.call(&"shot", shot_name)
