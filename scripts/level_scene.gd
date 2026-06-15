extends Node2D

var textures: Array[Texture2D] = [
	preload("res://assets/LevelScene/Level 1/Dachs_Gilbert.png"),
	preload("res://assets/LevelScene/Level 2/Elch_Bill.png"),
	preload("res://assets/LevelScene/Level 3/Kuckuck_Rudi.png"),
	preload("res://assets/LevelScene/Level 4/Murmeltier_Harald.png"),
	preload("res://assets/LevelScene/Level 5/Steinadler_Herbert.png"),
	preload("res://assets/LevelScene/Level 6/Steinbock_Berta.png"),
	preload("res://assets/LevelScene/Level 7/Erdmännchen.png"),
	preload("res://assets/LevelScene/Level 8/Kamel_Trixi.png"),
	preload("res://assets/LevelScene/Level 9/Fennik_Marcello.png"),
	preload("res://assets/LevelScene/Level 10/Blauwal_Eddi.png"),
	preload("res://assets/LevelScene/Level 11/Delfin_Lora.png"),
	preload("res://assets/LevelScene/Level 12/Orca_Robert.png"),
	preload("res://assets/LevelScene/Level 13/Orangutan_Patrick.png"),
	preload("res://assets/LevelScene/Level 14/Panda_Ulrike.png"),
	preload("res://assets/LevelScene/Level 15/Tucan_Sebastian.png"),
]

var background_textures: Array[Texture] = [
	preload("res://assets/LevelScene/Background1.png"),
	preload("res://assets/LevelScene/Background2.png"),
	preload("res://assets/LevelScene/Background3.png"),
	preload("res://assets/LevelScene/Background4.png"),
	preload("res://assets/LevelScene/Background5.png")
]

var level1_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 1/Correct_Sound_toDachs_Gilbert.mp3"),
	preload("res://assets/LevelScene/Level 1/Eichhörnchen_Filler.mp3"),
	preload("res://assets/LevelScene/Level 1/Eule_Filler.mp3"),
]
var level2_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 2/CorrectSoundTo_Elch_Bill.mp3"),
	preload("res://assets/LevelScene/Level 2/Igel_Filler.mp3"),
	preload("res://assets/LevelScene/Level 2/Rotkehlchen_Filler.mp3"),
]
var level3_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 3/CorrectSoundto_kuckkuck_Rudi.mp3"),
	preload("res://assets/LevelScene/Level 3/Wildschwein_Filler.mp3"),
	preload("res://assets/LevelScene/Level 3/Wolf_Filler.mp3"),
]
var level4_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 4/Murmeltier_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 4/Falke_Filler.mp3"),
	preload("res://assets/LevelScene/Level 4/Braunbär_Filler (1).mp3"),
]
var level5_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 5/Steinadler_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 5/Kleiber_Filler.mp3"),
	preload("res://assets/LevelScene/Level 5/Gämse_Filler.mp3"),
]
var level6_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 6/Steinbock_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 6/Rotes Eichhörnchen_Filler.mp3"),
	preload("res://assets/LevelScene/Level 6/Luchs_Filler.mp3"),
]
var level7_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 7/ErdmännchenCorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 7/Frosch_Filler.mp3"),
	preload("res://assets/LevelScene/Level 7/Antilope_Filler.mp3"),
]
var level8_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 8/Kamel_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 8/Klapperschlange_Filler.mp3"),
	preload("res://assets/LevelScene/Level 8/Känguru_Filler.mp3"),
]
var level9_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 9/Fennek_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 9/Leguan_Filler.mp3"),
	preload("res://assets/LevelScene/Level 9/Leopard_Filler.mp3"),
]
var level10_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 10/Blauwal_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 10/Krokodil_Filler.mp3"),
	preload("res://assets/LevelScene/Level 10/Biber_Filler.mp3"),
]
var level11_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 11/Delfin_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 11/Kröte_Filler.mp3"),
	preload("res://assets/LevelScene/Level 11/Pinguin_Filler.mp3"),
]
var level12_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 12/Orca_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 12/Schildkröte_Filler.mp3"),
	preload("res://assets/LevelScene/Level 12/Schwan_Filler.mp3"),
]
var level13_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 13/Oragutan_CorrectSound.mp3"),
	preload("res://assets/LevelScene/Level 13/Capybara_Filler.mp3"),
	preload("res://assets/LevelScene/Level 13/Ara_Filler.mp3"),
]
var level14_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 14/Panda_correctSound.mp3"),
	preload("res://assets/LevelScene/Level 14/Faultier_Filler.mp3"),
	preload("res://assets/LevelScene/Level 14/Elefant_Filler.mp3"),
]
var level15_sounds: Array[AudioStream] = [
	preload("res://assets/LevelScene/Level 15/Tucan_Correct_Sound.mp3"),
	preload("res://assets/LevelScene/Level 15/Nashorn_Filler.mp3"),
	preload("res://assets/LevelScene/Level 15/Komodowaran_Filler (1).mp3"),
]

@export var soundBtns: Array[TextureButton] = []

var my_sounds: Array[AudioStream] = []
var correct_sound_index := 0

@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var background: TextureRect = $Background
@onready var object: TextureRect = $Object

func _ready():
	randomize()
	var source_sounds: Array[AudioStream]
	object.texture = textures[global.current_level-1]
	
	global.selected_sound = -1
	
	for btn in soundBtns:
		btn.scale = Vector2(0.25, 0.25)
		btn.modulate = Color(1,1,1,1)
	
	background.texture = background_textures[int(ceil(global.current_level / 3.0)) - 1]
	
	match global.current_level:
		1: source_sounds = level1_sounds
		2: source_sounds = level2_sounds
		3: source_sounds = level3_sounds
		4: source_sounds = level4_sounds
		5: source_sounds = level5_sounds
		6: source_sounds = level6_sounds
		7: source_sounds = level7_sounds
		8: source_sounds = level8_sounds
		9: source_sounds = level9_sounds
		10: source_sounds = level10_sounds
		11: source_sounds = level11_sounds
		12: source_sounds = level12_sounds
		13: source_sounds = level13_sounds
		14: source_sounds = level14_sounds
		15: source_sounds = level15_sounds
		_: source_sounds = []

	my_sounds = source_sounds.duplicate()
	my_sounds.shuffle()

	var correct = source_sounds[0]
	for i in my_sounds.size():
		if my_sounds[i] == correct:
			correct_sound_index = i
			break

func _on_sound_button_1_pressed():
	audio_player.stream = my_sounds[0]
	global.selected_sound = 0
	audio_player.play()
	for btn in soundBtns:
		btn.scale = Vector2(0.25, 0.25)
		btn.modulate = Color(1,1,1,1)
	soundBtns[0].scale = Vector2(0.3,0.3)
	soundBtns[0].modulate = Color(0.5, 0.5, 0.5, 0.5)

func _on_sound_button_2_pressed():
	audio_player.stream = my_sounds[1]
	global.selected_sound = 1
	audio_player.play()
	for btn in soundBtns:
		btn.scale = Vector2(0.25, 0.25)
		btn.modulate = Color(1,1,1,1)
	soundBtns[1].scale = Vector2(0.3,0.3)
	soundBtns[1].modulate = Color(0.5, 0.5, 0.5, 0.5)

func _on_sound_button_3_pressed():
	global.selected_sound = 2
	audio_player.stream = my_sounds[2]
	audio_player.play()
	for btn in soundBtns:
		btn.scale = Vector2(0.25, 0.25)
		btn.modulate = Color(1,1,1,1)
	soundBtns[2].scale = Vector2(0.3,0.3)
	soundBtns[2].modulate = Color(0.5, 0.5, 0.5, 0.5)

func _on_confirm_button_pressed():
	if global.selected_sound == -1:
		return

	if global.selected_sound == correct_sound_index:
		if global.current_level == global.unlocked_levels and global.unlocked_levels < 15:
			global.unlocked_levels += 1
		if((global.unlocked_levels-1) % 3 == 0 and global.unlocked_levels > 2):
			get_tree().change_scene_to_file("res://scenes/CleaningScene.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/MainWorldScene.tscn")
