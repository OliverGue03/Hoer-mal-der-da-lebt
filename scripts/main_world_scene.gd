extends Node2D

@export var buttons: Array[TextureButton] = []
@export var locks: Array[TextureRect] = []
@export var clouds: Array[TextureRect] = []

func _ready():
	for btn in buttons:
		btn.visible = false
	for lock in locks:
		lock.visible = true
	var total_buttons = buttons.size() if buttons.size() < global.unlocked_levels else global.unlocked_levels
	for i in total_buttons:
		buttons[i].visible = true
		if i > 0:
			locks[i-1].visible = false
	var user_clouds = int(global.unlocked_levels)
	if(user_clouds == 1):
		$Path_Wolke5/PathFollow_Wolke5/Cloud5.move()
		$Path_Wolke5/PathFollow_Wolke5/Cloud5.has_completed_movement = true
	
	if(user_clouds > 1):
		$Path_Wolke5/PathFollow_Wolke5/Cloud5.queue_free()
		
	if(user_clouds == 4):
		$Path_Wolke4/PathFollow_Wolke4/Cloud4.move()
		$Path_Wolke4/PathFollow_Wolke4/Cloud4.has_completed_movement = true
		
	if(user_clouds > 4):
		$Path_Wolke4/PathFollow_Wolke4/Cloud4.queue_free()
		
	if(user_clouds == 7):
		$Path_Wolke3/PathFollow_Wolke3/Cloud3.move()
		$Path_Wolke3/PathFollow_Wolke3/Cloud3.has_completed_movement = true
		
	if(user_clouds > 7):
		$Path_Wolke3/PathFollow_Wolke3/Cloud3.queue_free()
		
	if(user_clouds == 10):
		$Path_Wolke2/PathFollow_Wolke2/Cloud2.move()
		$Path_Wolke2/PathFollow_Wolke2/Cloud2.has_completed_movement = true
		
	if(user_clouds > 10):
		$Path_Wolke2/PathFollow_Wolke2/Cloud2.queue_free()
		
	if(user_clouds == 13):
		$Path_Wolke1/PathFollow_Wolke1/Cloud1.move()
		$Path_Wolke1/PathFollow_Wolke1/Cloud1.has_completed_movement = true
		
	if(user_clouds > 13):
		$Path_Wolke1/PathFollow_Wolke1/Cloud1.queue_free()
		
