class_name UpgradeOffer
extends RefCounted
## The few upgrades shown between two runs, picked at random. Each can be bought once, and the
## player may ask for other ones once.

const COUNT := 3

var defs: Array[UpgradeDef] = []

var _all: Array[UpgradeDef]
var _shop: UpgradeShop
var _rng: RandomNumberGenerator
var _odds: Dictionary[StringName, float]
var _bought: Dictionary[StringName, bool] = {}
var _redrawn := false


## [param odds] holds how likely an upgrade is, next to 1.0 for any that it leaves out.
func _init(
	all: Array[UpgradeDef],
	shop: UpgradeShop,
	rng: RandomNumberGenerator,
	odds: Dictionary[StringName, float] = {}
) -> void:
	_all = all
	_shop = shop
	_rng = rng
	_odds = odds
	defs = _draw([])


## False once it is used, and when there are no other upgrades to show.
func can_redraw() -> bool:
	return not _redrawn and _all.size() > COUNT


func redraw() -> bool:
	if not can_redraw():
		return false
	_redrawn = true
	defs = _draw(defs)
	return true


func is_bought(index: int) -> bool:
	return _bought.has(defs[index].id)


func can_buy(index: int) -> bool:
	return not is_bought(index) and _shop.can_buy(defs[index])


func buy(index: int) -> bool:
	if not can_buy(index) or not _shop.buy(defs[index]):
		return false
	_bought[defs[index].id] = true
	return true


## Upgrades in [param seen] or already bought come back only when too few others are left.
func _draw(seen: Array[UpgradeDef]) -> Array[UpgradeDef]:
	var fresh: Array[UpgradeDef] = []
	var stale: Array[UpgradeDef] = []
	for def: UpgradeDef in _all:
		if def in seen or _bought.has(def.id):
			stale.append(def)
		else:
			fresh.append(def)
	var drawn: Array[UpgradeDef] = []
	while drawn.size() < COUNT and not (fresh.is_empty() and stale.is_empty()):
		drawn.append(_take(stale if fresh.is_empty() else fresh))
	# Something is always within reach when anything is.
	var affordable := _all.filter(_is_open)
	if not affordable.is_empty() and not drawn.any(_is_open):
		drawn[-1] = _take(affordable)
	return drawn


func _is_open(def: UpgradeDef) -> bool:
	return not _bought.has(def.id) and _shop.can_buy(def)


## Removes and returns one, by its odds.
func _take(from: Array[UpgradeDef]) -> UpgradeDef:
	var weights := PackedFloat32Array()
	for def: UpgradeDef in from:
		weights.append(_odds.get(def.id, 1.0))
	return from.pop_at(maxi(_rng.rand_weighted(weights), 0))
