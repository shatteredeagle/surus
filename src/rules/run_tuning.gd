class_name RunTuning
extends Resource
## How long a hoarder run lasts.

@export var full_energy := 100.0
## Energy lost each second when a run begins.
@export var drain_at_start := 0.5
## How much faster it drains after each second. This is what makes every run end.
@export var drain_growth := 0.006
@export var energy_per_water := 0.5
