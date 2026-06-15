extends TextureButton

func _on_mouse_entered() -> void:
	scale = Vector2(0.85, 0.85)

func _on_mouse_exited() -> void:
	scale = Vector2(0.8, 0.8)
