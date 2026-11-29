extends Node
class_name WeaponChanger

const SWORD_SCENE = preload("res://player/player_logic/weapons/sword/sword.tscn")
const ANTIMATTERGUN_SCENE = preload("res://player/player_logic/weapons/Antimatter_Gun/antimatter_gun.tscn")

signal weapon_equipped(weapon: Node2D)
signal weapon_unequipped

@onready var weapon_holder = $".."

var _weapons: Dictionary = {}
var current_weapon: Node2D = null

func _ready() -> void:
	_setup_weapons.call_deferred()

func _setup_weapons() -> void:
	_weapons["sword"] = _create_weapon(SWORD_SCENE)
	_weapons["amg"] = _create_weapon(ANTIMATTERGUN_SCENE)

func _create_weapon(scene: PackedScene) -> Node2D:
	var weapon: Node2D = scene.instantiate()
	weapon_holder.add_child(weapon)
	_deactivate(weapon)
	return weapon

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_1"):
		_switch_to("sword")
	if event.is_action_pressed("weapon_2"):
		_switch_to("amg")

func _switch_to(id: String) -> void:
	var next: Node2D = _weapons[id]
	if next == current_weapon:
		return
	if current_weapon:
		_deactivate(current_weapon)
		weapon_unequipped.emit()
	current_weapon = next
	_activate(current_weapon)
	weapon_equipped.emit(current_weapon)

func _activate(weapon: Node2D) -> void:
	weapon.visible = true
	weapon.process_mode = Node.PROCESS_MODE_INHERIT

func _deactivate(weapon: Node2D) -> void:
	weapon.visible = false
	weapon.process_mode = Node.PROCESS_MODE_DISABLED
