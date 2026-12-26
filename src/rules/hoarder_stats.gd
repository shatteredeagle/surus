class_name HoarderStats
extends Listener
## The hoarder's current abilities: tuned values with upgrades applied on top.

const HEAR_FARTHER := &"hear_farther"
const LONGER_ECHO := &"longer_echo"
const BURROW_FASTER := &"burrow_faster"
const GLOW := &"glow"
const TOUGHER := &"tougher"
## Echo fade value that means the echo stays forever.
const NEVER := 0.0
## A creak leads you to a tunnel, so it must still be heard at the distance that starts it.
const CREAK_HEARD_FARTHER := 2.0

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


## The hunter's digging carries farther than its ripples, because a ping can show it far
## beyond them.
func heard_farther(kind: NoiseEvent.Kind) -> float:
	match kind:
		NoiseEvent.Kind.DIG:
			return tuning.dig_heard_farther
		NoiseEvent.Kind.CREAK:
			return CREAK_HEARD_FARTHER
	return 1.0


func ping_speed() -> float:
	return tuning.ping_speed


func ambient() -> float:
	return tuning.ambient_brightness


func echo_fade() -> float:
	if tuning.echo_fade <= NEVER:
		return NEVER
	return tuning.echo_fade * shop.effect(LONGER_ECHO)


## Catches per run that cost no water.
func toughness() -> int:
	return shop.owned(TOUGHER)


## How far off a glow can be seen, or zero without the upgrade.
func glow_reach() -> float:
	var level := maxi(shop.owned(GLOW), 1 if tuning.glow_always else 0)
	if level == 0:
		return 0.0
	return tuning.glow_range * shop.effect(GLOW, 1)


## Brightness of the glow of something at a distance.
func glow_at(distance: float) -> float:
	var reach := glow_reach()
	if reach <= 0.0:
		return 0.0
	return tuning.glow_brightness * smoothstep(1.0, 0.4, distance / reach)
