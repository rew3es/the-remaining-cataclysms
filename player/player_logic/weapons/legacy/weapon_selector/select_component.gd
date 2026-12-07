extends Node
@export var selector_scene: PackedScene
var selector
	
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("weapons_selector"):
		selector = selector_scene.instantiate()
		get_parent().add_child(selector)

	if event.is_action_released("weapons_selector"):
		selector.queue_free()
