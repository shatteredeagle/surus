class_name LeviathanTuning
extends SwimTuning
## Every number that shapes how the leviathan moves. One unit is about ten metres here.

@export_group("Weight")
@export var top_speed := 26.0
## How fast a turn builds and stops. Lower feels heavier.
@export var turn_response := 2.5
## How far ahead of its heading the player can aim, in degrees.
@export var aim_lead := 80.0
## Below this share of top speed it turns more slowly.
@export var full_turn_speed := 0.4
## Share of the turn rate left when it is not moving, so that it can leave a wall.
@export var still_turn := 0.25

@export_group("Body")
@export var body_length := 60.0

@export_group("Mouth")
## How far from the middle of the open mouth it eats.
@export var mouth_reach := 12.0
## Share of top speed left with the mouth open.
@export var mouth_drag := 0.8
## For comparing: eats without holding the button.
@export var mouth_always_open := false

@export_group("Growth")
## Size gained for each unit of energy eaten. Tiny, so that overeating stays what matters.
@export var growth_rate := 0.0005
## Added for each unit eaten beyond a full reserve.
@export var growth_bonus := 0.01
@export var largest_size := 2.5

@export_group("Hearing")
## How far it hears, as a multiple of how far each noise carries.
@export var hearing := 1.0
## Share of its hearing that top speed takes away. Zero turns the effect off.
@export var speed_cost := 0.65
## Above 1, slow swimming costs little.
@export var speed_curve := 1.5
## How fast hearing follows the speed.
@export var speed_response := 1.5
## Faint light on everything near the camera. Normally only sound shows the world.
@export var ambient_brightness := 0.0
## Its own rumble shows rock this far away, at rest and at top speed.
@export var rumble_on := true
@export var rumble_reach_slow := 60.0
@export var rumble_reach := 190.0
@export var rumble_brightness := 0.35

@export_group("Distant hoarders")
@export var hoarders_on := true
## Whether their pings also light the rock and food around them.
@export var pings_light_rock := true
@export var hoarder_count := 5
@export var hoarder_ping_reach := 130.0
@export var hoarder_wait_shortest := 6.0
@export var hoarder_wait_longest := 10.0
@export var ping_heard_farther := 10.0
@export var ping_speed := 90.0
@export var echo_fade := 4.0


## How far the rumble shows rock, at a share of top speed.
func rumble_at(share: float) -> float:
	return lerpf(rumble_reach_slow, rumble_reach, clampf(share, 0.0, 1.0))


func turn_share(speed: float) -> float:
	return clampf(speed / maxf(top_speed * full_turn_speed, 0.01), still_turn, 1.0)
