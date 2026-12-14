extends Area2D

@onready var reload_time: Timer = $ReloadTime
@onready var crosshair_sprites: AnimatedSprite2D = $CrosshairSprites
@onready var spray_audio: AudioStreamPlayer2D = $SprayAudio
@onready var die_sound: AudioStreamPlayer2D = $DieSound

const POISON_CLOUD = preload("uid://booeqkl38qat5")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_global_mouse_position()
	
	if GlobalVarables.ammo <= 0 and reload_time.is_stopped():
		crosshair_sprites.play("empty")
	
	if Input.is_action_just_pressed("left_click") and reload_time.is_stopped():
		reload_time.start()
		crosshair_sprites.play("reload")
		GlobalVarables.can_shoot = false
		spray_audio.pitch_scale = randf_range(0.8, 1.5)
		spray_audio.play()
		
		var poison = POISON_CLOUD.instantiate()
		add_child(poison)
		
		#if GlobalVarables.ammo > 0:
			#GlobalVarables.ammo += -1
		#else:
			#reload_time.start()
			#crosshair_sprites.play("reload")	
	


func _on_reload_time_timeout() -> void:
	crosshair_sprites.play("default")
	GlobalVarables.ammo = 10
	GlobalVarables.can_shoot = true
