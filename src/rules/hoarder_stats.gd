class_name HoarderStats
extends RefCounted
## The hoarder's current abilities: tuned values with upgrades applied on top.

const HEAR_FARTHER := &"hear_farther"
const LONGER_ECHO := &"longer_echo"
const BURROW_FASTER := &"burrow_faster"
## Echo fade value that means the echo stays forever.
const NEVER := 0.0

var tuning: HoarderTuning
var shop: UpgradeShop

var _default_range: float


func _init(p_tuning: HoarderTuning, p_shop: UpgradeShop) -> void:
	tuning = p_tuning
	shop = p_shop
	_default_range = p_tuning.hearing_range


func burrow_speed() -> float:
	return tuning.burrow_speed * shop.effect(BURROW_FASTER)


func ping_reach() -> float:
	return tuning.hearing_range * shop.effect(HEAR_FARTHER)


## How much farther than normal the hoarder hears noises made by others.
func hearing() -> float:
	return ping_reach() / maxf(_default_range, 0.01)


func echo_fade() -> float:
	if tuning.echo_fade <= NEVER:
		return NEVER
	return tuning.echo_fade * shop.effect(LONGER_ECHO)
