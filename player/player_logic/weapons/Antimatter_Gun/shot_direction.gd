extends Node
class_name ShotDirection

signal current_mouse_position(direction: Vector2)

@export var shot_logic: Node
@export var aim: AimToMouse

func _ready() -> void:
	if shot_logic != null and shot_logic.has_signal("attacked"):
		shot_logic.attacked.connect(_send_position)

func get_direction() -> Vector2:
	if aim == null:
		return Vector2.UP
	return aim.get_direction()

func _send_position() -> void:
	current_mouse_position.emit(get_direction())
