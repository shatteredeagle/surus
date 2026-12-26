class_name HoarderSliders
extends RefCounted
## The rows of the tuning panel in the hoarder phase.

## Property, label, lowest, highest, step.
const SLIDERS: Array[Array] = [
	[&"echo_fade", "Echo fade (seconds)", 1.0, TuningPanel.LONGEST_FADE, 0.5],
	[&"hearing_range", "Hearing range (metres)", 8.0, 90.0, 1.0],
	[&"ambient_brightness", "Ambient brightness", 0.0, 0.3, 0.005],
	[&"camera_distance", "Camera distance (metres)", 2.5, 20.0, 0.5],
	[&"burrow_speed", "Burrow speed (metres per second)", 3.0, 25.0, 0.5],
	[&"stick_turn_rate", "Stick turn speed (degrees per second)", 40.0, 165.0, 5.0],
	[&"mouse_sensitivity", "Mouse and trackpad speed", 0.02, 0.5, 0.01],
	[&"investigate_speed", "Hunter: slowest chase", 3.0, 15.0, 0.5],
	[&"chase_fastest", "Hunter: fastest chase", 5.0, 25.0, 0.5],
	[&"noise_fade", "Hunter: noise forgotten (seconds)", 1.0, 20.0, 0.5],
	[&"noise_curve", "Hunter: noise curve (1 is even)", 0.4, 3.0, 0.1],
	[&"rest_after", "Hunter: quiet until dark (seconds)", 2.0, 30.0, 1.0],
	[&"rest_show_range", "Hunter: seen in the dark (metres)", 1.0, 15.0, 0.5],
	[&"rest_faintness", "Hunter: brightness at rest", 0.0, 1.0, 0.05],
	[&"burrow_quiet_share", "Burrowing: silent below this speed", 0.1, 0.95, 0.05],
	[&"burrow_loudness", "Burrowing: loudness", 0.0, 1.0, 0.05],
	[&"burrow_reach", "Burrowing: heard within (metres)", 5.0, 50.0, 1.0],
	[&"full_energy", "Run: energy at the start", 20.0, 300.0, 5.0],
	[&"drain_at_start", "Run: energy lost each second", 0.0, 3.0, 0.05],
	[&"drain_growth", "Run: loses faster each second by", 0.001, 0.05, 0.001],
	[&"energy_per_water", "Run: energy from each water", 0.0, 3.0, 0.05],
	[&"water_lost", "Caught: share of found water lost", 0.0, 1.0, 0.05],
	[&"glow_range", "Glow: seen within (metres)", 5.0, 80.0, 1.0],
	[&"glow_brightness", "Glow: brightness", 0.0, 1.5, 0.05],
	[&"dash_speed", "Dash: speed (times full speed)", 1.0, 5.0, 0.1],
	[&"dash_seconds", "Dash: length (seconds)", 0.1, 1.5, 0.05],
	[&"dash_wait", "Dash: wait (seconds)", 0.0, 10.0, 0.25],
	[&"dash_loudness", "Dash: loudness", 0.0, 1.0, 0.05],
	[&"ring_reach", "Ripples: reach (metres)", 2.0, 40.0, 1.0],
	[&"ring_fade", "Ripples: fade (seconds)", 0.2, 6.0, 0.1],
	[&"ring_brightness", "Ripples: brightness", 0.0, 2.0, 0.05],
	[&"dig_heard_farther", "Hunter: heard farther than seen", 1.0, 4.0, 0.1],
	[&"ringing_faintness", "Ringing sand: brightness", 0.0, 1.0, 0.05],
	[&"sand_brightness", "Clay, walls, currents: brightness", 0.0, 1.5, 0.05],
	[&"ringing_reach", "Ringing sand: heard within (metres)", 10.0, 140.0, 5.0],
	[&"wall_leak", "Sound walls: noise let through", 0.0, 1.0, 0.05],
	[&"clay_reach", "Clay: how far sound carries", 0.05, 1.0, 0.05],
	[&"clay_touch", "Clay: how near a hunter feels you", 0.1, 1.0, 0.05],
	[&"clay_speed", "Clay: your speed", 0.2, 1.0, 0.05],
	[&"current_speed", "Currents: speed", 5.0, 50.0, 1.0],
	[&"current_steering", "Currents: steering", 0.0, 1.5, 0.05],
	[&"grain_brightness", "Currents: streaming sand brightness", 0.0, 2.0, 0.1],
	[&"tunnel_loudness", "Tunnels: noise that breaks them", 0.1, 1.0, 0.05],
	[&"tunnel_closed", "Tunnels: closed for (seconds)", 3.0, 60.0, 1.0],
	[&"tunnel_creak_reach", "Tunnels: creak heard within (metres)", 0.0, 80.0, 2.0],
	[&"shelf_range", "Echo shelves: ping within (metres)", 3.0, 30.0, 1.0],
	[&"shelf_reach", "Echo shelves: heard within (metres)", 10.0, 140.0, 5.0],
]
## Property and label of everything that can be switched off.
const SWITCHES: Array[Array] = [
	[&"ringing_on", "Ringing sand"],
	[&"walls_on", "Sound walls"],
	[&"clay_on", "Clay sand"],
	[&"currents_on", "Currents"],
	[&"tunnels_on", "Loose tunnels"],
	[&"shelves_on", "Echo shelves"],
	[&"sereth_on", "Sereth ghosts"],
	[&"edges_on", "Coloured screen edge"],
]

## Switches that are not hazards, so "all" leaves them alone.
const EXTRAS: Array[Array] = [
	[&"glow_always", "Water glows without the upgrade"],
	[&"glow_hunters", "Hunters glow when water does"],
]
