extends Node2D
var player: CharacterBody2D
var weapon_array: Array[Node]
var curent_player_choise: Node

func _ready() -> void:
	player = get_parent()
	get_tree().node_added.connect(_on_node_added)
	
func _on_node_added(node: Node) -> void:
	if node.get_parent() == player and node.is_in_group("weapon"):
		weapon_array = _find_all_player_weapons(player)
		print(weapon_array.map(func(w): return w.name))
func _find_all_player_weapons(player_node: CharacterBody2D) -> Array:
	var temp_array: Array[Node] = []
	for child in player_node.get_children():
		if child.is_in_group("weapon"):
			temp_array.append(child)
	return temp_array



func _on_first_weapon_mouse_entered() -> void:
	if weapon_array.size() > 0:
		curent_player_choise = weapon_array[0]

func _on_second_weapon_mouse_entered() -> void:
	if weapon_array.size() > 1:
		curent_player_choise = weapon_array[1]

func _on_first_weapon_mouse_exited() -> void:
	curent_player_choise = null

func _on_second_weapon_mouse_exited() -> void:
	curent_player_choise = null

func _process(_delta: float) -> void:
	print(curent_player_choise)

func _exit_tree() -> void:
	print("Сцена удаляется!")
