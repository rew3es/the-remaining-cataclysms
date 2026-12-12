#смысл магической палки в том что она будет обездвиживать врага на некоторое время 

extends Node
class_name MagicStickGeneral
@export var hitbox: HitboxComponent
@export var collision: CollisionShape2D
var cooldown
@export var fast_shot_cooldown: float = 0.8
@export var power_shot_cooldown: float = 1.0
@export var shot_duracity: float = 0.2
@export var shot_distance: int = 1500
@export var direction_component: ShotDirection
var current_direction
var can_shot := true
signal attacked

func _ready() -> void:
	direction_component.current_mouse_position.connect(_direction)
	hitbox.visible = false
	
func _direction(_direction_p: Vector2) -> void:
	current_direction = _direction_p
	

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("fast_attack_key") and can_shot:
		attacked.emit()
		_fire()
		_setup_attack(false)
	if event.is_action_pressed("powerful_attack_key") and can_shot:
		attacked.emit()
		_fire()
		_setup_attack(true)
		

func _fire():
	var start_pos := hitbox.position
	_toggle_hitbox(true)
	var tween = create_tween()
	tween.tween_property(hitbox, "position", start_pos + current_direction * shot_distance, shot_duracity)
	await tween.finished
	await get_tree().create_timer(cooldown).timeout # ***
	_toggle_hitbox(false)
	hitbox.position = start_pos
	
func _toggle_hitbox(action: bool): 
	can_shot = not can_shot
	hitbox.monitorable = action
	hitbox.monitoring = action
	hitbox.visible = action
func _setup_attack(is_attack_powerful: bool):
	if is_attack_powerful:
		hitbox.attack_data.damage = 50; cooldown = power_shot_cooldown
	else: hitbox.attack_data.damage = 40; cooldown = fast_shot_cooldown

func _process(_delta: float) -> void:
	if can_shot:
		hitbox.visible = false
		_toggle_hitbox(false)
		_toggle_hitbox(false)
	else: hitbox.visible = true; 
