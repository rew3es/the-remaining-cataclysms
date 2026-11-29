class_name ItemData
extends Resource

@export var id: String = ""
@export var title: String = "Item"
@export_multiline var description: String = ""
@export var icon: Texture2D
@export var stackable: bool = true
@export var max_stack: int = 99

func use(_target: Node) -> bool:
	return false
