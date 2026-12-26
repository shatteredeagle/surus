class_name UpgradeShop
extends RefCounted
## Holds one phase's currency and the upgrades bought with it.

signal changed

var currency := 0.0
var defs: Array[UpgradeDef] = []

var _owned: Dictionary[StringName, int] = {}


func _init(p_defs: Array[UpgradeDef]) -> void:
	defs = p_defs


func earn(amount: float) -> void:
	currency += maxf(amount, 0.0)
	changed.emit()


## Takes a share of the currency and returns how much was lost.
func lose_share(share: float) -> float:
	var lost := currency * clampf(share, 0.0, 1.0)
	currency -= lost
	changed.emit()
	return lost


## Clears the currency and every upgrade that is not permanent.
func start_life() -> void:
	currency = 0.0
	for def: UpgradeDef in defs:
		if not def.permanent:
			_owned.erase(def.id)
	changed.emit()


func owned(id: StringName) -> int:
	return _owned.get(id, 0)


func cost(def: UpgradeDef) -> int:
	return def.cost(owned(def.id))


func can_buy(def: UpgradeDef) -> bool:
	return currency >= cost(def)


## Buys one level. Returns false, and takes nothing, when it costs too much.
func buy(def: UpgradeDef) -> bool:
	if not can_buy(def):
		return false
	currency -= cost(def)
	_owned[def.id] = owned(def.id) + 1
	changed.emit()
	return true


## Total multiplier from an upgrade, 1.0 when it is not owned or does not exist. The first
## [param free] levels only switch something on and do not multiply.
func effect(id: StringName, free: int = 0) -> float:
	for def: UpgradeDef in defs:
		if def.id == id:
			return def.effect(maxi(owned(id) - free, 0))
	return 1.0
