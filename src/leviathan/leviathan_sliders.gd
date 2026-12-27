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
	[&"hearing", "Hearing (times normal)", 0.2, 3.0, 0.05],
	[&"speed_cost", "Hearing: share lost at top speed", 0.0, 1.0, 0.05],
	[&"speed_curve", "Hearing: curve (1 is even)", 0.5, 4.0, 0.1],
	[&"rumble_reach", "Rumble: shows rock within, at top speed", 0.0, 400.0, 10.0],
	[&"rumble_brightness", "Rumble: brightness", 0.0, 1.5, 0.05],
	[&"hoarder_ping_reach", "Hoarder pings: light within (units)", 20.0, 400.0, 10.0],
	[&"ambient_brightness", "Extra light on everything near", 0.0, 1.0, 0.02],
	[&"mouth_reach", "Mouth: size (units)", 3.0, 25.0, 0.5],
	[&"mouth_drag", "Mouth: speed left when open", 0.3, 1.0, 0.05],
	[&"mote_energy", "Food: energy in each mote", 0.0, 2.0, 0.02],
	[&"recover_seconds", "Food: grows back in (seconds)", 5.0, 400.0, 5.0],
	[&"drift_speed", "Food: drift (units per second)", 0.0, 10.0, 0.5],
	[&"hum_reach", "Food: densest heard within (units)", 50.0, 1000.0, 10.0],
	[&"drain_at_rest", "Hunger: each second at rest", 0.0, 3.0, 0.05],
	[&"drain_at_speed", "Hunger: added at top speed", 0.0, 5.0, 0.1],
	[&"drain_growth", "Hunger: grows with age by", 0.0, 0.03, 0.0005],
]
const EXTRAS: Array[Array] = [
	[&"rumble_on", "Your rumble shows nearby rock"],
	[&"hoarders_on", "Distant hoarders"],
	[&"pings_light_rock", "Their pings light the rock too"],
	[&"mouth_always_open", "Mouth always open"],
]
