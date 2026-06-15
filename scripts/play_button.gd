extends TextureButton

func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/CleaningScene.tscn")

func _on_mouse_entered() -> void:
	scale = Vector2(1.05, 1.05)

func _on_mouse_exited() -> void:
	scale = Vector2(1, 1)
