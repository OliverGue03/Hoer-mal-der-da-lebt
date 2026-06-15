extends Sprite2D

var dragging = false
var is_inside_dropable = false
var body_ref = false
var offset_mouse: Vector2
var initial_pos: Vector2
var initial_scale: Vector2
var target_platform = 0

var textures: Array[Texture2D] = [
	preload("res://assets/CleaningScene/Plastikmuellsack.png"),
	preload("res://assets/CleaningScene/BiomuellApfel.png"),
	preload("res://assets/CleaningScene/Papiermuell.png")
]
var open_bin_textures: Array[Texture2D] = [
	preload("res://assets/CleaningScene/PlastiktonneOffen.png"),
	preload("res://assets/CleaningScene/BiotonneOffen.png"),
	preload("res://assets/CleaningScene/PapiertonneOffen.png")
]
@export var trashs: Array[TextureRect] = []

func _ready():
	dragging = false
	is_inside_dropable = false
	body_ref = null
	global.is_dragging = false
	
	randomize()
	position = Vector2(100 + randi() % 500, 100 + randi() % 400)
	target_platform = randi() % textures.size()
	self.texture = textures[target_platform]
	if(target_platform == 2):
		scale = Vector2(0.25,0.25)
	else:
		scale = Vector2(0.3, 0.3)

func _process(delta: float):
	if dragging:
		if Input.is_action_just_pressed("click"):
			initial_pos = global_position
			offset_mouse = get_global_mouse_position() - global_position
			global.is_dragging = true
		if Input.is_action_pressed("click"):
			global_position = get_global_mouse_position() - offset_mouse
		elif Input.is_action_just_released("click"):
			var tween = get_tree().create_tween()
			if is_inside_dropable and body_ref.platform == target_platform + 1:
				tween.tween_property(self, "position", body_ref.position, 0.2).set_ease(Tween.EASE_OUT)
				tween.tween_property(self, "scale", Vector2(0.01, 0.01), 0.2).set_ease(Tween.EASE_OUT)
				tween.tween_callback(Callable(self, "queue_free")).set_delay(0.3)
				var original_texture = trashs[target_platform].texture
				trashs[target_platform].texture = open_bin_textures[target_platform]
				await get_tree().create_timer(0.3).timeout
				trashs[target_platform].texture = original_texture
				await get_tree().create_timer(0.3).timeout
				global.is_dragging = false
				get_tree().change_scene_to_file("res://scenes/MainWorldScene.tscn")
			else:
				tween.tween_property(self, "position", initial_pos, 0.2).set_ease(Tween.EASE_OUT)

func _on_area_2d_mouse_entered() -> void:
	if not global.is_dragging:
		dragging = true
		initial_scale = scale
		scale = Vector2(scale.x + 0.05, scale.y + 0.05)

func _on_area_2d_mouse_exited() -> void:
	if not global.is_dragging:
		dragging = false
		scale = initial_scale

func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("dropable"):
		is_inside_dropable = true
		body_ref = body

func _on_area_2d_body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("dropable") and body_ref == body:
		is_inside_dropable = false
