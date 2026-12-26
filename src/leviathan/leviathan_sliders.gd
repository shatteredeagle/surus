class_name LeviathanSliders
extends RefCounted
## The rows of the tuning panel in the leviathan phase: property, label, lowest, highest, step.

const SLIDERS: Array[Array] = [
	[&"top_speed", "Top speed (units per second)", 5.0, 80.0, 1.0],
	[&"response", "Momentum: how fast speed builds", 0.1, 3.0, 0.05],
	[&"coast", "Momentum: how fast it slows", 0.02, 1.5, 0.02],
	[&"grip", "Sideways drift: how fast it stops", 0.2, 4.0, 0.1],
	[&"turn_rate", "Fastest turn (degrees per second)", 5.0, 90.0, 1.0],
	[&"turn_response", "How fast a turn builds", 0.5, 10.0, 0.25],
	[&"stick_turn_rate", "Stick turn speed (degrees per second)", 5.0, 90.0, 1.0],
	[&"mouse_sensitivity", "Mouse and trackpad speed", 0.01, 0.5, 0.01],
	[&"aim_lead", "How far ahead you can aim (degrees)", 20.0, 120.0, 5.0],
	[&"camera_distance", "Camera distance (units)", 20.0, 200.0, 2.0],
	[&"camera_height", "Camera height (units)", 0.0, 80.0, 2.0],
	[&"camera_follow", "Camera: how fast it follows", 0.4, 8.0, 0.2],
	[&"camera_lead", "Camera: turns to where you aim", 0.0, 1.0, 0.05],
	[&"bank_degrees", "Camera: lean in turns (degrees)", 0.0, 40.0, 1.0],
	[&"ambient_brightness", "Light on nearby rock", 0.0, 1.0, 0.02],
]
