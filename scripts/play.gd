extends Button

@onready var loading_screen: TextureRect = %LoadingScreen
@onready var start_game_timer: Timer = $StartGameTimer


func _on_button_down() -> void:
	#loading_screen.visible = true
	#start_game_timer.start()
	GlobalVarables.next_sceene_path = "res://scenes/game.tscn"
	get_tree().change_scene_to_file("res://scenes/loading.tscn")


func _on_start_game_timer_timeout() -> void:
	pass
