extends Node
class_name AntimatterGunShotLogic

const AMMO_SCENE = preload("res://player/player_logic/weapons/Antimatter_Gun/Amo/Ammo.tscn")
var _can_shoot := true
var current_direction: Vector2 = Vector2.UP
@onready var direction_component: ShotDirection = $Direction
@onready var AntimatterGeneral: Antimatter_Gun_General = $".." 
@onready var Reload_comp: Reload = $"../ReloadComponent"
@onready var config_example: AntimatterGunConfig = $"../Config"
@onready var ammos_available: int = config_example.magazine_capacity
var ammo
var direction
signal attaked

func _ready() -> void: #сцена подгружается когда игрок нажимает на цифру 2, и выгружается когда игрок нажимает на цифру 1
	if config_example.AntimatterGunNode == null:
		return
	direction_component.current_mouse_position.connect(_direction)
	AntimatterGeneral.fast_antimatter_gun_shot.connect(_fast_shot)
	AntimatterGeneral.powerful_antimatter_gun_shot.connect(_powerful_shot)
	
	
func _input(event) -> void:
	if event.is_action_pressed("gun_reload") and not event.is_echo():
		ammos_available = await Reload_comp.reload(ammos_available, config_example.magazine_capacity)

func _fast_shot():
	await _shot(config_example.gun_cooldown, 1, 0)
func _powerful_shot():
	await _shot(config_example.power_gun_cooldown, 3, config_example.bust_interval)

		

func _direction(_direction_p: Vector2) -> void:
	current_direction = _direction_p


func _shot(parameter_gun_cooldown: float, times: int, interval):
	if not _can_shoot or Reload_comp.is_reloading: return
	if ammos_available > 0:
		attaked.emit() 
		_can_shoot = false
		_fire(times, interval)
		await get_tree().create_timer(parameter_gun_cooldown).timeout
		_can_shoot = true
	
func _fire(shots: int, interval: float) -> void:
	for _shot_index in shots:
		if ammos_available <= 0:
			break
		ammos_available -= 1
		_initialization()
		await _move_bullet()
		if is_instance_valid(ammo) and not ammo.is_queued_for_deletion():
			ammo.queue_free()
		await get_tree().create_timer(interval).timeout 

func _initialization():
	ammo = AMMO_SCENE.instantiate()
	config_example.AntimatterGunNode.add_child(ammo)
	ammo.global_position = config_example.AntimatterGunNode.global_position
	direction = current_direction
	ammo.rotation = direction.angle()

func _move_bullet():
	for i in config_example.ammo_frames:
			if not is_instance_valid(ammo) or ammo.is_queued_for_deletion():
				break
			ammo.global_position += direction * config_example.ammo_speed
			await get_tree().process_frame
