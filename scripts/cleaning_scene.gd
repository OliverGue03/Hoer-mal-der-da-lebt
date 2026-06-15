extends Node2D

var background_textures: Array[Texture] = [
	preload("res://assets/CleaningScene/Background1.png"),
	preload("res://assets/CleaningScene/Background2.png"),
	preload("res://assets/CleaningScene/Background3.png"),
	preload("res://assets/CleaningScene/Background4.png"),
	preload("res://assets/CleaningScene/Background5.png")
]

@onready var background: TextureRect = $Background

func _ready():
	background.texture = background_textures[int(ceil(global.unlocked_levels / 3.0)) - 1]
