class_name HungerTuning
extends Resource
## How long a leviathan lives.

## The most energy a body of size 1 can hold. It starts full.
@export var full_energy := 100.0
## Energy lost each second by a young body of size 1 that lies still.
@export var drain_at_rest := 0.5
## Added at full speed. It grows with the square of speed, so rushing costs far more.
@export var drain_at_speed := 1.2
## Drain is multiplied by size to this power. Above 1, a larger body empties its reserve
## sooner. That is the price of growing.
@export var size_power := 1.25
## How much of the first drain is added with each second lived. This ends most lives.
@export var drain_growth := 0.0043
## No life is longer than this many seconds, however much it eats.
@export var longest_life := 600.0
