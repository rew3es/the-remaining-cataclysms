class_name HUD
extends CanvasLayer

@export var health_bar: ProgressBar
@export var slots_container: VBoxContainer
@export var slot_ui_scene: PackedScene

@export_group("Inventory")
@export var inventory_panel: Control
@export var inventory_grid: GridContainer
@export var inventory_slot_ui_scene: PackedScene

var _slot_widgets: Dictionary = {}
var _current_inventory: InventoryComponent = null

func _ready() -> void:
	_on_health_changed(PlayerState.current_health, PlayerState.max_health)
	PlayerState.health_changed.connect(_on_health_changed)
	
	if not PlayerState.health_slots.is_empty():
		_build_slots_ui(PlayerState.health_slots)
	PlayerState.slots_registered.connect(_build_slots_ui)
	PlayerState.slot_updated.connect(_on_slot_updated)
	
	if inventory_panel:
		inventory_panel.visible = false
		
	if PlayerState.inventory:
		_bind_inventory(PlayerState.inventory)
	PlayerState.inventory_registered.connect(_bind_inventory)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_inventory") and inventory_panel:
		PlayerState.can_player_attack_now = not PlayerState.can_player_attack_now # ДОБАВЛЕНО СТАСОМ !!!!!!!!!!
		inventory_panel.visible = not inventory_panel.visible
		get_viewport().set_input_as_handled()

func _bind_inventory(inv: InventoryComponent) -> void:
	_current_inventory = inv
	_current_inventory.inventory_updated.connect(_refresh_inventory_grid)
	_refresh_inventory_grid()

func _refresh_inventory_grid() -> void:
	if not inventory_grid or not inventory_slot_ui_scene or not _current_inventory:
		return
		
	for child in inventory_grid.get_children():
		child.queue_free()
		
	for i in range(_current_inventory.slots.size()):
		var slot_widget := inventory_slot_ui_scene.instantiate() as InventorySlotUI
		inventory_grid.add_child(slot_widget)
		slot_widget.setup(i, _current_inventory.slots[i])
		slot_widget.slot_clicked.connect(_on_inventory_slot_clicked)

func _on_inventory_slot_clicked(index: int) -> void:
	var player := get_tree().get_first_node_in_group("player")
	if _current_inventory and player:
		_current_inventory.use_slot(index, player)

func _build_slots_ui(slots: Array[HealthSlot]) -> void:
	if not slots_container or not slot_ui_scene:
		return
		
	for child in slots_container.get_children():
		child.queue_free()
	_slot_widgets.clear()
	
	for slot in slots:
		var widget: SlotUI = slot_ui_scene.instantiate() as SlotUI
		slots_container.add_child(widget)
		widget.setup(slot)
		_slot_widgets[slot] = widget

func _on_slot_updated(slot: HealthSlot) -> void:
	if _slot_widgets.has(slot):
		var widget: SlotUI = _slot_widgets[slot]
		widget.update_display()

func _on_health_changed(current: int, maximum: int) -> void:
	if health_bar:
		health_bar.max_value = maximum
		health_bar.value = current
