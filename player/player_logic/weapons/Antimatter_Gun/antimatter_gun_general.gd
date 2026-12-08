extends Node
class_name Antimatter_Gun_General

signal fast_antimatter_gun_shot
signal powerful_antimatter_gun_shot

func _input(event) -> void:
	if event.is_action_pressed("fast_attack_key") and PlayerState.can_player_attack_now:
		fast_antimatter_gun_shot.emit()
	if event.is_action_pressed("powerful_attack_key") and PlayerState.can_player_attack_now:
		powerful_antimatter_gun_shot.emit()
