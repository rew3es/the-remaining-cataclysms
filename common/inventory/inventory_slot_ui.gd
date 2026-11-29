class_name InventorySlotUI
extends Button

signal slot_clicked(index: int)

@onready var icon_rect: TextureRect = $Icon
@onready var quantity_label: Label = $QuantityLabel

var _slot_index: int = -1

func _ready() -> void:
	pressed.connect(_on_pressed)

func setup(index: int, slot_data: InventorySlot) -> void:
	_slot_index = index
	
	if slot_data and slot_data.item_data:
		icon_rect.texture = slot_data.item_data.icon
		icon_rect.visible = true
		tooltip_text = "%s\n%s" % [slot_data.item_data.title, slot_data.item_data.description]
		
		if slot_data.item_data.stackable and slot_data.quantity > 1:
			quantity_label.text = str(slot_data.quantity)
			quantity_label.visible = true
		else:
			quantity_label.visible = false
	else:
		icon_rect.texture = null
		icon_rect.visible = false
		quantity_label.visible = false
		tooltip_text = ""

func _on_pressed() -> void:
	slot_clicked.emit(_slot_index)
