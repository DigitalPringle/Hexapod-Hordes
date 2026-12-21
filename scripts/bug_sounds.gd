extends Button

@onready var label: Label = $Label
@onready var texture_rect: TextureRect = $TextureRect
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ladybug_sounds: AudioStreamPlayer2D = $LadybugSounds
@onready var hurt_voice_sounds: AudioStreamPlayer2D = $HurtVoiceSounds
@onready var die_sound: AudioStreamPlayer2D = $DieSound



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalVarables.play_bugsounds == true:
		label.text = "VOICE ON"
		animated_sprite_2d.play("fly")
	
	else:
		label.text = "VOICE OFF"
		animated_sprite_2d.play("die")


func _on_button_down() -> void:
	
	die_sound.play()
	
	if GlobalVarables.play_bugsounds == true:
			GlobalVarables.play_bugsounds = false
			hurt_voice_sounds.play()
	else:
		GlobalVarables.play_bugsounds = true
		ladybug_sounds.play()
