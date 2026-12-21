extends Area2D

@onready var enemy_spawner: Node2D = $"."
@onready var enemy_sprites: AnimatedSprite2D = $EnemySprites
@onready var enemy_collision_r: CollisionPolygon2D = $EnemyCollisionR
@onready var enemy_collision_l: CollisionPolygon2D = $EnemyCollisionL
@onready var dragonfly_sounds: AudioStreamPlayer2D = $DragonflySounds
@onready var die_sound: AudioStreamPlayer2D = $DieSound


var speed = 0.005
var max_size = 2
var fly_speed = 5
var fly_left = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	GlobalVarables.bugs_in_game += 1
	
	if GlobalVarables.play_bugsounds == true:
		dragonfly_sounds.play()
	
	fly_left = randi_range(0, 1)
	
	position = Vector2(randi_range(-255, 255), randi_range(-44.0, -170))
	
	scale.x = 0.1
	scale.y = 0.1
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Move To Player
	if scale.x < max_size and GlobalVarables.hp > 0:
		scale.x += speed
	
	if scale.y < max_size and GlobalVarables.hp > 0:
		scale.y += speed
	
	# Fly
	if fly_left == 1:
		position.x += fly_speed
		enemy_sprites.flip_h = false
	else:
		position.x += -fly_speed
		enemy_sprites.flip_h = true
	
	# Destroy When Rounds Over
	if GlobalVarables.kills >= GlobalVarables.needed_kills or GlobalVarables.s_attack_activate == true:
		queue_free()
	
	# Attack Player
	if scale.x >= max_size and scale.y >= max_size:
		#if GlobalVarables.hp <= 1:
		queue_free()
		
		if GlobalVarables.hp > 0:
			GlobalVarables.hp += -1
		
	
	# Set Hitbox Positions
	if enemy_sprites.flip_h == true:
		enemy_collision_r.disabled = true
		enemy_collision_l.disabled = false
	else:
		enemy_collision_r.disabled = false
		enemy_collision_l.disabled = true
	
	# Play Victory Animation
	#if GlobalVarables.hp <= 0:
		#enemy_sprites.play("victory")
	
	

# Shoot Enemy
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click") and GlobalVarables.can_shoot == true and GlobalVarables.ammo > 0 and GlobalVarables.hp > 0:
		queue_free()
		die_sound.play()
		


# When Destroyed
func _on_tree_exited() -> void:
	if GlobalVarables.kills < GlobalVarables.needed_kills and scale.x < max_size and scale.y < max_size:
		GlobalVarables.score += 1
		GlobalVarables.kills += 1
		GlobalVarables.bugs_in_game += -1
		
		if GlobalVarables.s_attack_activate == false and GlobalVarables.round > 9:
			GlobalVarables.super_attack += 1

# Change Flight Direction
func _on_fly_timer_timeout() -> void:
	if fly_left == 0:
		fly_left = 1
	else:
		fly_left = 0
