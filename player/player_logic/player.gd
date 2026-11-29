extends CharacterBody2D

@export var health_component: HealthComponent
@export var inventory_component: InventoryComponent

func _ready() -> void:
	if health_component:
		PlayerState.register_health_slots(health_component._runtime_slots)
		health_component.slot_damaged.connect(_on_slot_damaged)
		
		health_component.died.connect(_on_died)
		
	if inventory_component:
		PlayerState.register_inventory(inventory_component)

func _on_slot_damaged(slot: HealthSlot, _damage: int) -> void:
	PlayerState.notify_health_updated(slot)

func _on_died() -> void:
	queue_free()
