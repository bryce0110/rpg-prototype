class_name Character extends Node2D

@export var stats: CharacterStats
@export var is_player: bool

@export var icon: Texture2D
@export var texture: Texture2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var anim: AnimationPlayer = $AnimationPlayer

var hp: int
var mp: int
var time: float

func _ready() -> void:
	hp = stats.max_hp
	mp = stats.max_mp
	time = (200 / (log(stats.agility) + 2) - 25) * randf_range(0.9, 1.1)
	
	sprite.texture = texture

func attack(target: Character) -> void:
	if target.hp <= 0:
		print("%s is already dead!" % target.stats.name)
	else:
		target.hp -= stats.attack
		print("%s attacks %s for %d damage!" % [stats.name, target.stats.name, stats.attack])
