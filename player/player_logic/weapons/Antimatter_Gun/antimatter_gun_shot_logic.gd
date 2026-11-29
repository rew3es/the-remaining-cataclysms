extends Node
class_name AntimatterGunShotLogic

const AMMO_SCENE = preload("res://player/player_logic/weapons/Antimatter_Gun/Amo/Ammo.tscn")
@export var AntimatterGunNode: Node2D 
@export var ammo_speed: int = 90
@export var gun_cooldown: float = 0.2
@export var ammo_frames: int = 8 
var _can_shoot := true
var current_direction: Vector2 = Vector2.UP
@onready var direction_component: ShotDirection = $Direction

@onready var Reload_comp: Reload = $"../ReloadComponent"
@onready var config_example: AntimatterGunConfig = $"../Config"
@onready var ammos_available: int = config_example.magazine_capacity

signal attaked


func _ready() -> void: #сцена подгружается когда игрок нажимает на цифру 2, и выгружается когда игрок нажимает на цифру 1
	if AntimatterGunNode == null:
		return
	direction_component.current_mouse_position.connect(_direction)
	
func _input(event) -> void:
	if event.is_action_pressed("fast_attack_key") and not event.is_echo():
		await _shot()
	if event.is_action_pressed("gun_reload") and not event.is_echo():
		ammos_available = await Reload_comp.reload(ammos_available, config_example.magazine_capacity)
		
func _direction(direction: Vector2) -> void:
	current_direction = direction


func _shot():
	if not _can_shoot or Reload_comp.is_reloading:
		return
	if ammos_available > 0:
		ammos_available -= 1
		print(ammos_available)
		attaked.emit() 
		_can_shoot = false
		_fire()
		await get_tree().create_timer(gun_cooldown).timeout
		_can_shoot = true
	else: print("your magazine is empty") 
	
func _fire() -> void:
	var ammo := AMMO_SCENE.instantiate()
	AntimatterGunNode.add_child(ammo)
	ammo.global_position = AntimatterGunNode.global_position

	var direction := current_direction      # снимок на момент выстрела
	ammo.rotation = direction.angle()       # пригодится, когда у пули будет спрайт

	for i in ammo_frames:
		if not is_instance_valid(ammo):
			return
		ammo.global_position += direction * ammo_speed
		await get_tree().process_frame

	ammo.queue_free()
