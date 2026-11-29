@tool
class_name PickupItem
extends Area2D

@export var item_data: ItemData:
	set(value):
		item_data = value
		_update_sprite()

@export_range(1, 99) var quantity: int = 1

@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	_update_sprite()
	if not Engine.is_editor_hint():
		body_entered.connect(_on_body_entered)

func _update_sprite() -> void:
	if is_node_ready() and sprite and item_data:
		sprite.texture = item_data.icon

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and PlayerState.inventory:
		var leftover: int = PlayerState.inventory.add_item(item_data, quantity)
		
		if leftover == 0:
			print("Selected: ", item_data.title, " x", quantity)
			queue_free()
		elif leftover < quantity:
			quantity = leftover
			print("Partially selected. Remains on the ground: ", quantity)
