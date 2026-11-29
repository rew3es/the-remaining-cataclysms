class_name InventorySlot
extends Resource

@export var item_data: ItemData:
	set(value):
		item_data = value
		if item_data and not item_data.stackable:
			quantity = 1
		elif item_data and quantity > item_data.max_stack:
			quantity = item_data.max_stack

@export_range(1, 999) var quantity: int = 1:
	set(value):
		if item_data and not item_data.stackable:
			quantity = 1
		elif item_data:
			quantity = clampi(value, 1, item_data.max_stack)
		else:
			quantity = max(1, value)
