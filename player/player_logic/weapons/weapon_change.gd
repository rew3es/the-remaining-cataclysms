extends Node
class_name WeaponChanger

const SWORD_SCENE = preload("res://player/player_logic/weapons/sword/sword.tscn")

signal weapon_equipped(weapon: Node2D)
signal weapon_unequipped

@onready var weapon_holder = $".."
var current_weapon: Node2D = null

func _input(event):
	if event.is_action_pressed("weapon_1"):
		equip_sword()
		
	if event.is_action_pressed("weapon_2"):
		unequip_sword()

func equip_sword():
	if current_weapon != null:
		return
		
	current_weapon = SWORD_SCENE.instantiate()
	weapon_holder.add_child(current_weapon)
	weapon_equipped.emit(current_weapon)
func unequip_sword():
	if current_weapon == null:
		return
		
	weapon_unequipped.emit()
	current_weapon.queue_free()
	current_weapon = null
