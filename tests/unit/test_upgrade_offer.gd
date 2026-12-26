extends GutTest

var _shop: UpgradeShop


func _offer(
	costs: Array[float], water: float, play_seed: int = 1, odds: Variant = null
) -> UpgradeOffer:
	var defs: Array[UpgradeDef] = []
	for index: int in costs.size():
		var def := UpgradeDef.new()
		def.id = StringName("u%d" % index)
		def.base_cost = costs[index]
		defs.append(def)
	_shop = UpgradeShop.new(defs)
	_shop.earn(water)
	var rng := RandomNumberGenerator.new()
	rng.seed = play_seed
	var chances: Dictionary[StringName, float] = {}
	if odds != null:
		chances.assign(odds as Dictionary)
	return UpgradeOffer.new(defs, _shop, rng, chances)


func _has_twice(defs: Array[UpgradeDef]) -> bool:
	return defs.any(func(def: UpgradeDef) -> bool: return defs.count(def) > 1)


func test_shows_three_different_ones_that_vary() -> void:
	var seen: Dictionary[StringName, bool] = {}
	for play_seed: int in 40:
		var offer := _offer([5.0, 5.0, 5.0, 5.0, 5.0, 5.0], 0.0, play_seed)
		assert_eq(offer.defs.size(), 3)
		assert_false(_has_twice(offer.defs))
		seen[offer.defs[0].id] = true
	assert_eq(seen.size(), 6)


func test_odds_make_one_more_likely_and_leave_the_rest_possible() -> void:
	var times := {&"u0": 0, &"u1": 0}
	for play_seed: int in 200:
		var offer := _offer([5.0, 5.0, 5.0, 5.0, 5.0, 5.0], 0.0, play_seed, {&"u0": 5.0})
		for def: UpgradeDef in offer.defs:
			if times.has(def.id):
				times[def.id] += 1
	assert_gt(times[&"u0"], (times[&"u1"] as int) * 3 / 2)
	assert_gt(times[&"u1"], 0)


func test_something_offered_is_affordable_when_anything_is() -> void:
	for play_seed: int in 60:
		var offer := _offer([50.0, 50.0, 50.0, 50.0, 50.0, 5.0], 10.0, play_seed)
		assert_true(range(3).any(offer.can_buy))
		assert_true(offer.redraw())
		assert_true(range(3).any(offer.can_buy), "and after another draw")
		assert_false(_has_twice(offer.defs))


func test_other_ones_can_be_asked_for_once() -> void:
	var offer := _offer([5.0, 5.0, 5.0, 5.0, 5.0, 5.0], 0.0)
	var first := offer.defs.duplicate()
	assert_true(offer.redraw())
	for def: UpgradeDef in offer.defs:
		assert_does_not_have(first, def)
	assert_false(offer.can_redraw())
	assert_false(offer.redraw())


func test_no_redraw_when_there_is_nothing_else_to_show() -> void:
	assert_false(_offer([5.0, 5.0, 5.0], 0.0).can_redraw())


func test_each_can_be_bought_once_while_the_water_lasts() -> void:
	var offer := _offer([5.0, 5.0, 5.0], 11.0)
	assert_true(offer.buy(0))
	assert_false(offer.buy(0), "once")
	assert_true(offer.buy(1))
	assert_false(offer.buy(2), "too expensive")
	assert_eq(_shop.currency, 1.0)
	assert_true(offer.is_bought(0))
