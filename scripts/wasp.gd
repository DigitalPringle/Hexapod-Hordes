extends Area2D

@onready var enemy_spawner: Node2D = $"."
@onready var enemy_sprites: AnimatedSprite2D = $EnemySprites
@onready var enemy_collision: CollisionShape2D = $EnemyCollision
@onready var shoot_time: Timer = $ShootTime
@onready var wasp_sounds: AudioStreamPlayer2D = $WaspSounds
@onready var die_sound: AudioStreamPlayer2D = $DieSound
@onready var warning_sound: AudioStreamPlayer2D = $WarningSound
@onready var whoosh_sound: AudioStreamPlayer2D = $WhooshSound

const SHOOTER_BULLET = preload("uid://jy4l5i0veeel")


var speed = 0.002
var max_size = 2
var semi_size = 0.5
var leave = false
var charge = 0.1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	GlobalVarables.bugs_in_game += 1
	
	if GlobalVarables.play_bugsounds == true:
		wasp_sounds.play()
	
	position = GlobalVarables.pos
	
	scale.x = 0.1
	scale.y = 0.1
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Move To Player
	if scale.x < max_size and !enemy_sprites.animation == "idle" and GlobalVarables.hp > 0 and leave == false:
		scale.x += speed
	
	if scale.y < max_size and !enemy_sprites.animation == "idle" and GlobalVarables.hp > 0 and leave == false:
		scale.y += speed
	
	# Leave
	if leave == true:
		scale.x += -speed
	
	if leave == true:
		scale.y += -speed
	
	# Destroy When Rounds Over
	if GlobalVarables.kills >= GlobalVarables.needed_kills or GlobalVarables.s_attack_activate == true:
		queue_free()
	
	# Start Charging
	if scale.x >= semi_size and scale.y >= semi_size and enemy_sprites.animation == "fly" and leave == false and shoot_time.is_stopped():
		shoot_time.start()
		enemy_sprites.play("idle")
		warning_sound.play()
		z_index = 1
	
	if scale.x <= 0.1 and scale.y <= 0.1:
		queue_free()
		
	
	# Play Victory Animation
	#if GlobalVarables.hp <= 0:
		#enemy_sprites.play("victory")
	
	
	# Attack Player
	if scale.x >= max_size and scale.y >= max_size:
		#if GlobalVarables.hp <= 1:
		queue_free()
			
		if GlobalVarables.hp > 0:
			GlobalVarables.hp += -1
		


# Shoot Enemy
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click") and GlobalVarables.can_shoot == true and GlobalVarables.ammo > 0 and GlobalVarables.hp > 0:
		queue_free()
		die_sound.play()
		

# When Destroyed
func _on_tree_exited() -> void:
	if GlobalVarables.kills < GlobalVarables.needed_kills and leave == false and scale.x < max_size and scale.y < max_size:
		GlobalVarables.score += 1
		GlobalVarables.kills += 1
		
		if GlobalVarables.s_attack_activate == false and GlobalVarables.round > 9:
			GlobalVarables.super_attack += 1
		
		GlobalVarables.bugs_in_game += -1


func _on_shoot_time_timeout() -> void:
	enemy_sprites.play("sting")
	whoosh_sound.play()
	charge = true
	speed = 0.035

	# Spawn Bullet
	#var bullet = SHOOTER_BULLET.instantiate()
	#add_child(bullet)



func _on_enemy_sprites_animation_finished() -> void:
	if enemy_sprites.animation == "shoot":
		enemy_sprites.play("leave")
		leave = true
