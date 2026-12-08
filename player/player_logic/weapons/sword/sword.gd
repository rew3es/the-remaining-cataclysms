extends Node2D
class_name Sword
enum Attack_type{FAST, POWERFUL}
@onready var hitbox: HitboxComponent = $HitboxComponent

@export var fast_attack: AttackData
@export var powerful_attack: AttackData

signal sword_attacked(attack_type: Attack_type)




func _input(event: InputEvent) -> void:
		if event.is_action_pressed("fast_attack_key") and $SwordComponent.can_attack and not event.is_echo() and PlayerState.can_player_attack_now:
			sword_attacked.emit(Attack_type.FAST)
			_attack_config(fast_attack.knockback_force, fast_attack.damage)
			$SwordComponent._attack_procces("fast")
			
		if event.is_action_pressed("powerful_attack_key") and $SwordComponent.can_attack and not event.is_echo() and PlayerState.can_player_attack_now:
			sword_attacked.emit(Attack_type.POWERFUL)
			_attack_config(powerful_attack.knockback_force, powerful_attack.damage)
			$SwordComponent._attack_procces("powerful")
			

func _attack_config(knockback_force: float, damage: int):
	hitbox.attack_data.knockback_force = knockback_force
	hitbox.attack_data.damage = damage
