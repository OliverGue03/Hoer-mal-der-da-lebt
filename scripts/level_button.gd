extends TextureButton

@export var level = 1

func _on_pressed() -> void:
	global.current_level = level
	get_tree().change_scene_to_file("res://scenes/LevelScene.tscn")
