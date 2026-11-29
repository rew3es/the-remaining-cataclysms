extends Node
class_name ShotDirection
signal current_mouse_position(direction: Vector2)
@onready var shot_logic: AntimatterGunShotLogic = $".."

func _ready() -> void:
	shot_logic.attaked.connect(_send_position)

func _mouse_possition_detect() -> Vector2:
	var origin := shot_logic.AntimatterGunNode.global_position
	var to_mouse := shot_logic.AntimatterGunNode.get_global_mouse_position() - origin
	if to_mouse.length_squared() < 1.0:
		return Vector2.UP          # мышь ровно на игроке — стреляем вверх
	return to_mouse.normalized()

func _send_position():
	current_mouse_position.emit(_mouse_possition_detect())
