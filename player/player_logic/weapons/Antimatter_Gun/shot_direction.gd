extends Node
class_name ShotDirection
signal current_mouse_position(cmp: String)
@onready var shot_logic: AntimatterGunShotLogic = $".."

func _ready() -> void:
	shot_logic.attaked.connect(_send_position)

func _mouse_possition_detect():
	var viewport = get_tree().root
	var mouse_position = viewport.get_mouse_position()
	var center = viewport.get_visible_rect().size / 2
	var direction = mouse_position - center 
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			return "right"
		else: return "left"
	else:
		if direction.y > 0: 
			return "down"
		else: return "up"

func _send_position():
	current_mouse_position.emit(_mouse_possition_detect())
