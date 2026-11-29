extends Node
class_name AntimatterGunShotLogic

const AMMO_SCENE = preload("res://player/player_logic/weapons/Antimatter_Gun/Amo/Ammo.tscn")
@export var AntimatterGunNode: Node2D 
@export var ammo_speed: int = 90
@export var gun_cooldown: float = 0.2
@export var ammo_frames: int = 11 
var frames = 0
var ammo: Node2D = null
var _can_shoot := true
var current_direction: String = ""
@onready var direction_component: ShotDirection = $Direction

signal attaked


func _ready() -> void: #сцена подгружается когда игрок нажимает на цифру 2, и выгружается когда игрок нажимает на цифру 1
	if AntimatterGunNode == null:
		return
	direction_component.current_mouse_position.connect(_direction)
	
func _input(event) -> void:
	if event.is_action_pressed("fast_attack_key") and not event.is_echo():
		await _shot()
		
		
func _direction(cmp):
	current_direction = cmp


func _shot(): 
	if not _can_shoot:
		return
	attaked.emit() 
	_can_shoot = false
	_fire()
	await get_tree().create_timer(gun_cooldown).timeout
	_can_shoot = true
	
func _fire() -> void:
	var ammo := AMMO_SCENE.instantiate()
	AntimatterGunNode.add_child(ammo)
	ammo.global_position = AntimatterGunNode.global_position
	for i in ammo_frames:
		if not is_instance_valid(ammo):
			return
		match current_direction:
			"right": ammo.global_position.x += ammo_speed
			"left": ammo.global_position.x -= ammo_speed
			"up": ammo.global_position.y -= ammo_speed
			"down": ammo.global_position.y += ammo_speed
			
		
		await get_tree().process_frame

	ammo.queue_free()
