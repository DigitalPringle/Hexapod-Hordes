extends StaticBody2D

@onready var i_won_the_game_again_: AudioStreamPlayer = $"IWonTheGameAgain!"



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click"):
		i_won_the_game_again_.play()
