extends Resource
class_name SpawnData
@export_group("spawn data")
@export var object_scene: PackedScene
@export_range(0.0, 1.0, 0.01) var object_spawnrate: float = 0.1


func _to_string() -> String:
	return "SpawnData(scene: %s, spawn rate: %s)" % [object_scene, object_spawnrate]
