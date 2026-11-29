class_name ConsumableItem
extends ItemData

@export var heal_amount: int = 25

func use(target: Node) -> bool:
	var health := target.get_node_or_null("HealthComponent") as HealthComponent
	if health:
		print("Use item: ", title, " on ", heal_amount, " HP")
		return true
	return false
