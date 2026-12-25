class_name BotStyle
extends RefCounted
## How one kind of test player behaves.

const NAMES: Array[StringName] = [&"careful", &"middling", &"reckless"]

var title: StringName
## Share of full push while swimming. Below half of full speed, burrowing is silent.
var thrust: float
var ping_seconds: float
## How close a hunter it knows about may come before it reacts.
var flee_range: float
var dashes_to_flee: bool
var dashes_always: bool
## Goes quiet and stops pinging while a hunter is close.
var hides: bool
## Steers around ringing sand that a ping has shown.
var avoids_ringing: bool


static func named(wanted: StringName) -> BotStyle:
	var style := BotStyle.new()
	style.title = wanted
	style.thrust = 1.0
	match wanted:
		&"careful":
			style.thrust = 0.48
			style.ping_seconds = 7.0
			style.flee_range = 22.0
			style.hides = true
			style.avoids_ringing = true
		&"middling":
			style.ping_seconds = 4.0
			style.flee_range = 14.0
			style.dashes_to_flee = true
			style.avoids_ringing = true
		&"reckless":
			style.ping_seconds = 2.0
			style.dashes_always = true
		_:
			push_error("No bot style is called %s" % wanted)
	return style
