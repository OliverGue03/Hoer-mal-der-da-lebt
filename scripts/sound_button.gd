extends TextureButton

@export var sound = 1

func _on_mouse_entered():
	if(global.selected_sound != (sound - 1)):
		scale = Vector2(0.27, 0.27)

func _on_mouse_exited() -> void:
	if(global.selected_sound != (sound - 1)):
		scale = Vector2(0.25, .25)
