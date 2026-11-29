extends Node
class_name Reload

var is_reloading: bool = false

func reload(current: int, max_ammo: int) -> int:
	if is_reloading or current >= max_ammo:
		return current

	is_reloading = true
	await get_tree().create_timer(0.35).timeout

	while current < max_ammo:
		current += 1
		await get_tree().create_timer(0.1).timeout

	is_reloading = false
	return current
