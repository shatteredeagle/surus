class_name UpgradeDef
extends Resource
## One upgrade, described entirely by data.

@export var id: StringName
@export var title := ""
@export var base_cost := 10.0
## Cost multiplier per level owned. The design asks for 1.07 to 1.15.
@export_range(1.0, 2.0) var growth := 1.12
## Effect multiplier per level owned.
@export_range(1.0, 2.0) var effect_per_level := 1.1


## Standard idle-game cost curve: base x growth ^ owned, rounded up to whole units.
func cost(owned: int) -> int:
	return ceili(base_cost * pow(growth, owned) - 0.0001)


func effect(owned: int) -> float:
	return pow(effect_per_level, owned)
