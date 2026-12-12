extends Node2D
class_name AimToMouse

@export var angle_offset_deg: float = 0.0   # подгонка под арт
@export var flip_when_aiming_left: bool = true
@export var dead_zone_px: float = 1.0

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return
	var to_mouse := get_global_mouse_position() - global_position
	if to_mouse.length() < dead_zone_px:
		return
	var offset := deg_to_rad(angle_offset_deg)
	var aiming_left := flip_when_aiming_left and to_mouse.x < 0.0
	if flip_when_aiming_left:
		scale.y = -1.0 if aiming_left else 1.0
	global_rotation = to_mouse.angle() + (-offset if aiming_left else offset)

func get_direction() -> Vector2:
	var to_mouse := get_global_mouse_position() - global_position
	if to_mouse.length_squared() >= dead_zone_px * dead_zone_px:
		return to_mouse.normalized()
	var offset := deg_to_rad(angle_offset_deg)
	if scale.y < 0.0:
		offset = -offset
	return Vector2.from_angle(global_rotation - offset)
