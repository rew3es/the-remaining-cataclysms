extends Node
class_name WeaponChanger

@export var First_weapon: PackedScene
@export var Second_weapon: PackedScene
@export var Third_weapon: PackedScene

signal weapon_equipped(weapon: Node2D)
signal weapon_unequipped
signal weapon_created

@onready var weapon_holder = $".."
var weapon_name: Array[String]
var _weapons: Dictionary = {}
var current_weapon: Node2D = null

func _ready() -> void:
	_setup_weapons.call_deferred()

func _setup_weapons() -> void:
	_weapons["first"] = _create_weapon(First_weapon)
	_weapons["second"] = _create_weapon(Second_weapon)
	_weapons["third"] = _create_weapon(Third_weapon)
	weapon_created.emit()

func _create_weapon(scene: PackedScene) -> Node2D:
	var weapon: Node2D = scene.instantiate()
	weapon_holder.add_child(weapon)
	weapon_name.append(weapon.name)
	_deactivate(weapon)
	return weapon

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("weapon_1"):
		_switch_to("first")
		print("1 button calls: switch weapon to " + weapon_name[0])
	if event.is_action_pressed("weapon_2"):
		_switch_to("second")
		print("2 button calls: switch weapon to " + weapon_name[1])
	if event.is_action_pressed("weapon_3"):
		_switch_to("third")
		print("3 button calls: switch weapon to " + weapon_name[2])
	if event.is_action_pressed("weapon_4"):
		_switch_to("four")
		print("4 button calls: switch weapon to " + weapon_name[3])
		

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
func return_current_weapon():
	return current_weapon
