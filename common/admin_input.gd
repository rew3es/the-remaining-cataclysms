extends Node
class_name AdminInputs
signal admininput
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("admin_input"):
		admininput.emit()
