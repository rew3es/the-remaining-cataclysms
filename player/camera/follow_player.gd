extends Camera2D

@export var player: CharacterBody2D

var is_player_died: bool = false

func _ready() -> void:
	position_smoothing_enabled = PLAYER_CONFIG.is_camera_position_smoothing_enabled
	position_smoothing_speed = PLAYER_CONFIG.camera_position_smoothing_speed
	
	PlayerState.player_died.connect(_on_player_died)

func _process(_delta: float) -> void:
	if is_player_died or not is_instance_valid(player):
		return
		
	if player_move.is_mooving_now:
		global_position = player.global_position

func _on_player_died() -> void:
	is_player_died = true
	
