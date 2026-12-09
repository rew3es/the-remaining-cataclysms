extends Node2D
class_name EnvironmentGeneration
@export var spawn_data: Array[SpawnData]
## Область типа Area2D в которой могут появляться обьекты из ресурса SpawnData
@export var spawn_area: Area2D
## Ограничение появления обьектов - чем больше число - тем меньше обьектов на карте. Оптимальное значение 200
@export var spawn_limiter: int = 175

func _ready() -> void:
	spawn_area.global_position = global_position
	for data in spawn_data:
		_spawn_objects(data)

func _get_spawn_area() -> float:
	var collision = spawn_area.get_node("CollisionShape2D")
	var shape = collision.shape as RectangleShape2D
	return shape.size.x * shape.size.y
func _get_spawn_count(data: SpawnData) -> int:
	@warning_ignore("integer_division")
	return roundi(_get_spawn_area() * data.object_spawnrate) / 200
func _spawn_objects(data: SpawnData) -> void:
	var count = _get_spawn_count(data)
	var collision = spawn_area.get_node("CollisionShape2D")
	var shape = collision.shape as RectangleShape2D
	
	for i in range(count):
		var object = data.object_scene.instantiate()
		
		var random_x = randf_range(-shape.size.x / 2, shape.size.x / 2)
		var random_y = randf_range(-shape.size.y / 2, shape.size.y / 2)
		var local_point = Vector2(random_x, random_y)
		var global_point = collision.to_global(local_point)
		
		
		add_child(object)
		object.global_position = global_point
		
	
