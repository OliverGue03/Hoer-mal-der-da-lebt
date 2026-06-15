extends TextureRect

@onready var path_follow = get_parent()  # MUSS PathFollow2D sein!
var speed := 3  # Anpassbar
var has_completed_movement = false

func move():
	if(has_completed_movement):
		path_follow.progress_ratio = 1.0
		return
	
	var tween = create_tween()
	tween.tween_property(path_follow, "progress_ratio", 1.0, speed)  # Neu: progress_ratio statt unit_offset!
	tween.play()
	tween.finished.connect(_on_movement_finished) 
	
func _on_movement_finished():
	has_completed_movement = true # Sicherheitshalber
