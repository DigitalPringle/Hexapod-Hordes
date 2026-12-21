extends Control

@onready var hp_text: Label = $MainCamera2D/HpText
@onready var you_died: TextureRect = $MainCamera2D/YouDied
@onready var score: Label = $MainCamera2D/Score
@onready var round_text: Label = $MainCamera2D/RoundText
@onready var kill_count: Label = $MainCamera2D/KillCount
@onready var well_done: TextureRect = $MainCamera2D/WellDone
@onready var round_timer: Timer = $RoundTimer
@onready var enemy_spawner: Node2D = %EnemySpawner
@onready var enemy_spawn_timer: Timer = %EnemySpawnTimer
@onready var ammo_text: Label = $MainCamera2D/AmmoText
@onready var restart: Button = $MainCamera2D/Restart
@onready var menu: Button = $MainCamera2D/Menu
@onready var super_attack: Label = $MainCamera2D/SuperAttack
@onready var super_attack_timer: Timer = $SuperAttackTimer
@onready var sattak_end_timer: Timer = $SattakEndTimer
@onready var video_background: VideoStreamPlayer = %VideoBackground
@onready var game_over_timer: Timer = $GameOverTimer
@onready var round_animation_player: AnimationPlayer = $MainCamera2D/WellDone/RoundAnimationPlayer
@onready var game_over_animation_player: AnimationPlayer = $MainCamera2D/YouDied/GameOverAnimationPlayer
@onready var restart_animation_player: AnimationPlayer = $MainCamera2D/Restart/RestartAnimationPlayer
@onready var menu_animation_player: AnimationPlayer = $MainCamera2D/Menu/MenuAnimationPlayer
@onready var player_die_sound: AudioStreamPlayer2D = $PlayerDieSound
@onready var round_over_sound: AudioStreamPlayer2D = $RoundOverSound
@onready var bug_flying_sound: AudioStreamPlayer2D = $BugFlyingSound



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Set HP Text
	#hp_text.text = "HP: " + str(GlobalVarables.hp)
	
	if GlobalVarables.bugs_in_game > 0 and !bug_flying_sound.playing:
		bug_flying_sound.play()
	if GlobalVarables.bugs_in_game <= 0:
		bug_flying_sound.stop()
	
	
	# Set Score Text
	score.text = str(GlobalVarables.score)
	
	# Set Round Text
	round_text.text = "Round " + str(GlobalVarables.round)
	
	# Set Kill Count Text
	kill_count.text = str(GlobalVarables.kills) + "/" + str(GlobalVarables.needed_kills)
	
	# Set Ammo Text
	#ammo_text.text = "Ammo " + str(GlobalVarables.ammo)
	
	# Set Super Attack Text
	#super_attack.text = str(GlobalVarables.super_attack) + "/" +str(GlobalVarables.s_attack_max)
	
	
	
	#if GlobalVarables.super_attack >= GlobalVarables.s_attack_max and GlobalVarables.hp > 0 and GlobalVarables.round > 4:
		#if Input.is_action_just_pressed("right_click"):
			#GlobalVarables.s_attack_activate = true
			#super_attack_timer.start()
			#GlobalVarables.super_attack = 0
			#
	
	
	# Death Screen
	if GlobalVarables.hp == 0 and you_died.visible == false:
		game_over_timer.start()
		you_died.scale = Vector2(0, 0)
		game_over_animation_player.play("appear")
		you_died.visible = true
		player_die_sound.play()
		
	
	# Round Complete Screen
	if GlobalVarables.kills >= GlobalVarables.needed_kills:
		GlobalVarables.kills = GlobalVarables.needed_kills
	
	if GlobalVarables.kills >= GlobalVarables.needed_kills and well_done.visible == false:
		round_timer.start()
		well_done.scale = Vector2(0, 0)
		round_animation_player.play("appear")
		round_over_sound.play()
		well_done.visible = true
		GlobalVarables.bugs_in_game = 0
		
		#enemy_spawner.spawn_enemies = false
		#video_background.stream.set_file("res://videos/background videos/vid_"+str(GlobalVarables.background)+"_end.ogv")
		#video_background.loop = false
		#video_background.play()
		
		if GlobalVarables.round == 9:
			#super_attack.visible = true
			pass
		
	


func _on_round_timer_timeout() -> void:
	round_animation_player.play("disappear")
	
	#well_done.visible = false
	GlobalVarables.kills = 0
	GlobalVarables.round += 1
	GlobalVarables.needed_kills = GlobalVarables.needed_kills + 8
	
	
	if GlobalVarables.round == 2:
		GlobalVarables.spawn_speed_start = 0.4
		GlobalVarables.spawn_speed_end = 1
		
	
	if GlobalVarables.round == 4:
		GlobalVarables.spawn_speed_start = 0.4
		GlobalVarables.spawn_speed_end = 1
		
	
	if GlobalVarables.round == 5:
		GlobalVarables.spawn_speed_start = 0.34
		GlobalVarables.spawn_speed_end = 0.8
		
	
	if GlobalVarables.round == 8:
		GlobalVarables.spawn_speed_start = 0.2
		GlobalVarables.spawn_speed_end = 0.6
		
	
	if GlobalVarables.round == 10:
		GlobalVarables.spawn_speed_start = 0.2
		GlobalVarables.spawn_speed_end = 0.5
		
	
	if GlobalVarables.round == 14:
		GlobalVarables.spawn_speed_start = 0.2
		GlobalVarables.spawn_speed_end = 0.3


func _on_super_attack_timer_timeout() -> void:
	GlobalVarables.s_attack_activate = false
	


func _on_game_over_timer_timeout() -> void:
	restart.scale = Vector2(0, 0)
	restart.visible = true
	restart_animation_player.play("appear")
	
	menu.scale = Vector2(0, 0)
	menu.visible = true
	menu_animation_player.play("appear")
