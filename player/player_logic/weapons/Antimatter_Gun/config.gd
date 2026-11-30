extends Node
class_name AntimatterGunConfig

@export var magazine_capacity: int = 30
@export var AntimatterGunNode: Node2D 
@export var ammo_speed: int = 3000
@export var gun_cooldown: float = 0.2
@export var power_gun_cooldown: float = 0.7
@export var ammo_frames: int = 30
@export var bust_interval: float = 0.1
@export var AntimattericSHL: AntimatterGunShotLogic
