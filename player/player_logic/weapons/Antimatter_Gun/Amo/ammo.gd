extends Node2D
class_name Ammo

@export var speed: float = 3000.0
@export var lifetime: float = 4.0
@export var show_delay: float = 0.1

var direction: Vector2 = Vector2.UP
var _life_left: float = 0.0

@onready var hitbox: HitboxComponent = $HitboxComponent
@onready var sprite: Sprite2D = $HitboxComponent/bullet

func setup(dir: Vector2, p_speed: float, p_lifetime: float) -> void:
	direction = dir
	speed = p_speed
	lifetime = p_lifetime
	rotation = dir.angle()

func _ready() -> void:
	_life_left = lifetime
	hitbox.body_entered.connect(_on_body_entered)

	if show_delay > 0.0:
		sprite.visible = false
		await get_tree().create_timer(show_delay).timeout
		sprite.visible = true

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	_life_left -= delta
	if _life_left <= 0.0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("environment"):
		queue_free()
