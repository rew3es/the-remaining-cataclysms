extends Node2D
class_name EnvironmentGeneration
@export var spawn_data: Array[SpawnData]
## Область типа Area2D в которой могут появляться обьекты из ресурса SpawnData
@export var spawn_area: Area2D
## Ограничение появления обьектов - чем больше число - тем меньше обьектов на карте. Оптимальное значение 200
@export var spawn_limiter: int = 175
## Минимальная дистанция между обьектами при спавне
@export var min_distance_e: float = 1000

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
	var _temp_coordinates_array: Array[Vector2]
	
	var min_distance: float = min_distance_e
	var max_attempts: int = 30
	
	for i in range(count):
		var local_point = Vector2()
		var valid_pos: bool = false
		
		for att in range(max_attempts):
			var random_x = randf_range(-shape.size.x / 2.0, shape.size.x / 2.0)
			var random_y = randf_range(-shape.size.y / 2.0, shape.size.y / 2.0)
			local_point = Vector2(random_x, random_y)
			
			valid_pos = true
			for ex_point in _temp_coordinates_array:
				if local_point.distance_squared_to(ex_point) < min_distance:
					valid_pos = false
					break
			
			if valid_pos: 
				break
		if not valid_pos: 
			continue
		
		_temp_coordinates_array.append(local_point)
		
		var object = data.object_scene.instantiate()
		var global_point = collision.to_global(local_point)
		
		
		
		add_child(object)
		object.global_position = global_point
