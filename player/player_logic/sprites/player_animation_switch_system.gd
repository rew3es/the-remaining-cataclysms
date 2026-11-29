extends Node
class_name PlayerAnimationSwitcher

@onready var character: AnimatedSprite2D = get_parent().player_animation
@onready var weapon_changer: WeaponChanger = get_parent().Player.get_node("ChangeWeaponComponent")

var sword_logic: SwordLogic = null

func _ready() -> void:
	weapon_changer.weapon_equipped.connect(_on_weapon_equipped)
	weapon_changer.weapon_unequipped.connect(_on_weapon_unequipped)
	character.play("idle")
	
func _on_weapon_equipped(weapon: Node2D):
	sword_logic = weapon.get_node_or_null("SwordComponent") as SwordLogic #получаем компанент логики меча
	if sword_logic == null:
		push_error("У оружия нет SwordComponent") 
		return
	sword_logic.character_stop_animation.connect(_stop_player_anim) 
	sword_logic.character_switch_animation_to_attack.connect(_swicth_player_anim_t_a)

func _on_weapon_unequipped():
	if sword_logic != null:
		if sword_logic.character_stop_animation.is_connected(_stop_player_anim):
			sword_logic.character_stop_animation.disconnect(_stop_player_anim)
		if sword_logic.character_switch_animation_to_attack.is_connected(_swicth_player_anim_t_a):
			sword_logic.character_switch_animation_to_attack.disconnect(_swicth_player_anim_t_a)
	sword_logic = null

func _stop_player_anim():
	character.stop()
func _swicth_player_anim_t_a():
	character.stop()
	character.play("attack")

func _input(_event: InputEvent) -> void:
	if (
		Input.is_action_pressed("move_player_forward") or
		Input.is_action_pressed("move_player_back") or
		Input.is_action_pressed("move_player_left") or
		Input.is_action_pressed("move_player_right")
	):	
		if sword_logic != null:
			if !sword_logic.is_attack_now:
				character.play("walk")
	else:
		if sword_logic != null:
			if !sword_logic.is_attack_now:
				character.play("idle")
