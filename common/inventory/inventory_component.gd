class_name InventoryComponent
extends Node

signal inventory_updated

@export var max_slots: int = 20
@export var initial_items: Array[InventorySlot] = []

var slots: Array[InventorySlot] = []

func _ready() -> void:
	slots.resize(max_slots)
	for init_slot in initial_items:
		if init_slot and init_slot.item_data:
			add_item(init_slot.item_data, init_slot.quantity)

func add_item(item: ItemData, amount: int = 1) -> int:
	var remaining: int = amount
	
	if item.stackable:
		for slot in slots:
			if slot != null and slot.item_data == item and slot.quantity < item.max_stack:
				var space_left: int = item.max_stack - slot.quantity
				var to_add: int = min(remaining, space_left)
				slot.quantity += to_add
				remaining -= to_add
				if remaining == 0:
					inventory_updated.emit()
					return 0

	for i in range(slots.size()):
		if slots[i] == null:
			var to_add: int = min(remaining, item.max_stack) if item.stackable else 1
			var new_slot := InventorySlot.new()
			new_slot.item_data = item
			new_slot.quantity = to_add
			slots[i] = new_slot
			remaining -= to_add
			if remaining == 0:
				break

	inventory_updated.emit()
	return remaining

func use_slot(index: int, user: Node) -> void:
	if index < 0 or index >= slots.size() or slots[index] == null:
		return
		
	var slot: InventorySlot = slots[index]
	var consumed: bool = slot.item_data.use(user)
	
	if consumed:
		slot.quantity -= 1
		if slot.quantity <= 0:
			slots[index] = null
			
		inventory_updated.emit()
