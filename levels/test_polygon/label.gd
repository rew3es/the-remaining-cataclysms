extends Label

var weapons_name_list
@onready var Player: CharacterBody2D = get_parent().player
@onready var ChangeWeaponComponentLink = Player.get_node_or_null("ChangeWeaponComponent")

func _ready() -> void:
	ChangeWeaponComponentLink.weapon_created.connect(_initalize)
	
func _initalize() -> void:
	weapons_name_list = ChangeWeaponComponentLink.weapon_name
	print(weapons_name_list)
	text = "ДЛЯ ТОГО ЧТОБЫ ВКЛЮЧИТЬ " + weapons_name_list[0] + " НАЖМИ 1
ДЛЯ ТОГО ЧТОБЫ ВКЛЮЧИТЬ " + weapons_name_list[1] + " НАЖМИ 2
У ПУШКИ ВСЕГО 30  ПАТРОНОВ. ЧТОБЫ ПЕРЕЗАРЯДИТСЯ НАЖМИ R
(сейчас у пушки есть только слабая атака на ctrl или левую кнопку мыши)"
