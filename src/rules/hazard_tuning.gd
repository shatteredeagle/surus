class_name HazardTuning
extends Resource
## Numbers and switches for the hazards in the sand.

@export_group("Switches")
@export var ringing_on := true
@export var walls_on := true
@export var clay_on := true
@export var currents_on := true
@export var tunnels_on := true
@export var shelves_on := true
@export var sereth_on := true
@export var edges_on := true

## How brightly a ping shows clay, walls and currents. Low, so they never fill the view.
@export var sand_brightness := 0.35

@export_group("Ringing sand")
@export var ringing_count := 8
@export var ringing_radius := 4.0
## How brightly a ping shows it, next to rock.
@export var ringing_faintness := 0.12
@export var ringing_reach := 80.0
@export var ringing_loudness := 1.0
## Seconds until a patch rings again while something moves in it.
@export var ringing_again := 1.5

@export_group("Sound walls")
## Share of a noise that gets through a wall.
@export var wall_leak := 0.2

@export_group("Clay sand")
## How far a noise made in clay carries, as a share of normal.
@export var clay_reach := 0.25
## How near a hunter must come to feel a hoarder in clay, as a share of normal.
@export var clay_touch := 0.5
## How fast the hoarder can move in clay, as a share of normal.
@export var clay_speed := 0.6

@export_group("Currents")
@export var current_speed := 20.0
## Share of the normal push that still works.
@export var current_steering := 0.25
## Brightness of the sand that streams around the hoarder. 0 turns it off.
@export var grain_brightness := 0.8

@export_group("Loose tunnels")
## A noise at least this loud at the tunnel brings it down.
@export var tunnel_loudness := 0.6
@export var tunnel_warning := 1.0
@export var tunnel_closed := 20.0
## Seconds between creaks while the hoarder is near, and how far they carry.
@export var tunnel_creak_every := 5.0
@export var tunnel_creak_reach := 32.0

@export_group("Echo shelves")
@export var shelf_range := 10.0
@export var shelf_reach := 70.0

@export_group("Sereth")
@export var sereth_count := 3
@export var ghost_gone := 20.0
