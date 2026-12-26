extends GutTest

const DEF_PATHS: Array[String] = [
	"res://data/hoarder/upgrades/hear_farther.tres",
	"res://data/hoarder/upgrades/longer_echo.tres",
	"res://data/hoarder/upgrades/burrow_faster.tres",
	"res://data/hoarder/upgrades/glow.tres",
	"res://data/hoarder/upgrades/tougher.tres",
]


func _def(base: float, growth: float) -> UpgradeDef:
	var def := UpgradeDef.new()
	def.id = &"test"
	def.base_cost = base
	def.growth = growth
	def.effect_per_level = 1.5
	return def


func test_cost_is_base_times_growth_to_the_owned() -> void:
	var def := _def(10.0, 1.15)
	assert_eq(def.cost(0), 10)
	assert_eq(def.cost(1), 12, "11.5 rounds up")
	assert_eq(def.cost(10), ceili(10.0 * pow(1.15, 10)))


func test_buying_takes_the_cost_and_raises_effect_and_price() -> void:
	var def := _def(10.0, 1.15)
	var shop := UpgradeShop.new([def])
	shop.earn(25.0)
	assert_true(shop.buy(def))
	assert_eq(shop.currency, 15.0)
	assert_eq(shop.owned(&"test"), 1)
	assert_eq(shop.effect(&"test"), 1.5)
	assert_eq(shop.cost(def), 12)


func test_buying_without_enough_changes_nothing() -> void:
	var def := _def(10.0, 1.15)
	var shop := UpgradeShop.new([def])
	shop.earn(9.9)
	assert_false(shop.buy(def))
	assert_eq(shop.currency, 9.9)
	assert_eq(shop.owned(&"test"), 0)


func test_losing_a_share_reports_the_loss() -> void:
	var shop := UpgradeShop.new([])
	shop.earn(30.0)
	assert_eq(shop.lose_share(0.5), 15.0)
	assert_eq(shop.currency, 15.0)


func test_unknown_upgrade_has_no_effect() -> void:
	assert_eq(UpgradeShop.new([]).effect(&"nothing"), 1.0)


func test_shipped_upgrades_follow_the_design_limits() -> void:
	for path: String in DEF_PATHS:
		var def := load(path) as UpgradeDef
		assert_ne(def.title, "")
		assert_between(def.growth, 1.07, 1.15, path)
		if def.id != HoarderStats.TOUGHER:
			assert_gt(def.effect_per_level, 1.0, path)
		assert_ne(def.benefit_text(), "")
		assert_false(def.benefit_text().contains("%d"))


func test_upgrades_work_on_top_of_tuned_values() -> void:
	var defs: Array[UpgradeDef] = []
	for path: String in DEF_PATHS:
		defs.append(load(path) as UpgradeDef)
	var tuning := HoarderTuning.new()
	var shop := UpgradeShop.new(defs)
	var stats := HoarderStats.new(tuning, shop)
	shop.earn(1000.0)
	for def: UpgradeDef in defs:
		shop.buy(def)
	tuning.burrow_speed = 20.0
	assert_almost_eq(stats.burrow_speed(), 20.0 * defs[2].effect_per_level, 0.001)
	assert_almost_eq(stats.ping_reach(), tuning.hearing_range * defs[0].effect_per_level, 0.001)
	assert_almost_eq(stats.echo_fade(), tuning.echo_fade * defs[1].effect_per_level, 0.001)
	tuning.echo_fade = HoarderStats.NEVER
	assert_eq(stats.echo_fade(), HoarderStats.NEVER, "never stays never")


func test_glow_needs_the_upgrade_and_reaches_farther_with_more() -> void:
	var glow := load("res://data/hoarder/upgrades/glow.tres") as UpgradeDef
	var shop := UpgradeShop.new([glow])
	var tuning := HoarderTuning.new()
	var stats := HoarderStats.new(tuning, shop)
	shop.earn(1000.0)
	assert_eq(stats.glow_at(1.0), 0.0)
	shop.buy(glow)
	assert_eq(stats.glow_reach(), tuning.glow_range)
	assert_gt(stats.glow_at(5.0), 0.0)
	assert_eq(stats.glow_at(tuning.glow_range + 1.0), 0.0)
	shop.buy(glow)
	shop.buy(glow)
	var farther := tuning.glow_range * pow(glow.effect_per_level, 2)
	assert_almost_eq(stats.glow_reach(), farther, 0.001)


func test_a_new_life_keeps_only_permanent_upgrades() -> void:
	var kept := _def(1.0, 1.1)
	kept.id = &"kept"
	kept.permanent = true
	var lost := _def(1.0, 1.1)
	var shop := UpgradeShop.new([kept, lost])
	shop.earn(10.0)
	shop.buy(kept)
	shop.buy(lost)
	shop.start_life()
	assert_eq(shop.currency, 0.0)
	assert_eq(shop.owned(&"kept"), 1)
	assert_eq(shop.owned(&"test"), 0)
