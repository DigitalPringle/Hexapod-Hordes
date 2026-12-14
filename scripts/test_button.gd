extends StaticBody2D

@onready var sfx_buttonpress: AudioStreamPlayer2D = $SfxButtonpress


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click"):
		sfx_buttonpress.play()
