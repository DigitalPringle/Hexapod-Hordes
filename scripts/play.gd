extends Area2D

@onready var loading_screen: TextureRect = %LoadingScreen
@onready var start_game_timer: Timer = $StartGameTimer


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click"):
		#loading_screen.visible = true
		#start_game_timer.start()
		GlobalVarables.next_sceene_path = "res://scenes/game.tscn"
		get_tree().change_scene_to_file("res://scenes/loading.tscn")


func _on_start_game_timer_timeout() -> void:
	pass
