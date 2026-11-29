extends Node
class_name WeaponChanger

const SWORD_SCENE = preload("res://player/player_logic/weapons/sword/sword.tscn")
const ANTIMATTERGUN_SCENE = preload("res://player/player_logic/weapons/Antimatter_Gun/antimatter_gun.tscn")

signal weapon_equipped(weapon: Node2D)
signal weapon_unequipped

@onready var weapon_holder = $".."
var current_weapon: Node2D = null

func _input(event):
	if event.is_action_pressed("weapon_1"):
		unequip_amg()
		equip_sword()
		
	if event.is_action_pressed("weapon_2"):
		unequip_sword()
		equip_amg()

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
	
func equip_amg(): # amg = Anti-Matter Gun 
	if current_weapon != null:
		return
		
	current_weapon = ANTIMATTERGUN_SCENE.instantiate()
	weapon_holder.add_child(current_weapon)
	weapon_equipped.emit(current_weapon)
func unequip_amg():
	if current_weapon == null:
		return
		
	weapon_unequipped.emit()
	current_weapon.queue_free()
	current_weapon = null
