extends Node
class_name SwordDirection
var sword_logic: SwordLogic
var hitbox_collision: CollisionShape2D
const REST_ROTATION_DEG := 90.0
const HOLD_AFTER_SWEEP  := 0.1
func setup_logic(logic_ref: SwordLogic):
	hitbox_collision = logic_ref.Hitbox_collision
	sword_logic = logic_ref



func _mouse_possition_detect():
	var viewport = get_tree().root
	var mouse_position = viewport.get_mouse_position()
	var center = viewport.get_visible_rect().size / 2
	var direction = mouse_position - center 
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			return "right"
		else: return "left"
	else:
		if direction.y > 0: 
			return "down"
		else: return "up"

func _sweep(axis: Vector2, reach: float, sweep_degrees: float, frames: int) -> void:
	var step := reach / frames
	var rotation_step := sweep_degrees / frames
	for _i in frames:
		hitbox_collision.global_position += axis * step
		hitbox_collision.global_rotation_degrees += rotation_step
		await get_tree().process_frame
	await get_tree().create_timer(HOLD_AFTER_SWEEP).timeout
	hitbox_collision.global_position -= axis * reach
	hitbox_collision.global_rotation_degrees = REST_ROTATION_DEG



func _attack_forward(type: String):
	match type:
		"fast":     await _sweep(Vector2.UP,   150.0, -135.0, 10)
		"powerful": await _sweep(Vector2.UP,   250.0, -135.0, 20)
func _attack_back(type: String):
	match type:
		"fast":     await _sweep(Vector2.DOWN, 150.0,  135.0, 10)
		"powerful": await _sweep(Vector2.DOWN, 250.0, -135.0, 20)  # проверить знак!
func _attack_right(type: String):
	match type:
		"fast":     await _sweep(Vector2.RIGHT, 150.0, 0.0, 10)
		"powerful": await _sweep(Vector2.RIGHT, 250.0, 0.0, 20)
func _attack_left(type: String):
	match type:
		"fast":     await _sweep(Vector2.LEFT, 150.0, 0.0, 10)  # или RIGHT/150
		"powerful": await _sweep(Vector2.LEFT, 250.0, 0.0, 20)
