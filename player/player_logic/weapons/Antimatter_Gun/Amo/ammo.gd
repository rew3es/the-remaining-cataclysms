extends Node
class_name Ammo

@onready var hitbox: HitboxComponent = $HitboxComponent

func _ready() -> void:
	hitbox.body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("environment"):
		queue_free()
