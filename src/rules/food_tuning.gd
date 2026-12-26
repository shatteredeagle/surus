class_name FoodTuning
extends Resource
## The fields of motes that the leviathan eats.

@export var dense_fields := 10
@export var dense_motes := 700
@export var thin_fields := 18
@export var thin_motes := 180
@export var smallest_radius := 34.0
@export var largest_radius := 56.0
## Height of a field as a share of its width.
@export var flatness := 0.5
@export var mote_energy := 0.4
@export var drift_speed := 1.5
## Middle of the time an eaten mote takes to come back.
@export var recover_seconds := 120.0
@export var hum_seconds := 1.6
## How far the densest field is heard. Thin ones carry less far.
@export var hum_reach := 600.0
