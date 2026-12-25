class_name StickResponse
extends RefCounted
## Shapes a stick so small movements aim finely and a full push still turns at full speed.
## A power curve on the stick's length is the usual approach. It keeps the direction as it is.


static func shape(stick: Vector2, curve: float) -> Vector2:
	var length := minf(stick.length(), 1.0)
	if length <= 0.0:
		return Vector2.ZERO
	return stick.normalized() * pow(length, maxf(curve, 0.1))
