extends Area2D

@onready var enemy_spawner: Node2D = $"."
@onready var enemy_sprites: AnimatedSprite2D = $EnemySprites
@onready var enemy_collision: CollisionShape2D = $EnemyCollision
@onready var fly_sounds: AudioStreamPlayer2D = $FlySounds
@onready var die_sound: AudioStreamPlayer2D = $DieSound
@onready var whoosh_sound: AudioStreamPlayer2D = $WhooshSound


var speed = 0.01
var max_size = 2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	GlobalVarables.bugs_in_game += 1
	
	if GlobalVarables.play_bugsounds == true:
		fly_sounds.play()
		
	whoosh_sound.play()
	
	
	position = GlobalVarables.pos
	
	scale.x = 0.1
	scale.y = 0.1
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Move To Player
	if scale.x < max_size and GlobalVarables.hp > 0:
		scale.x += speed
	
	if scale.y < max_size and GlobalVarables.hp > 0:
		scale.y += speed
	
	# Destroy When Rounds Over
	if GlobalVarables.kills >= GlobalVarables.needed_kills or GlobalVarables.s_attack_activate == true:
		queue_free()
	
	# Attack Player
	if scale.x >= max_size and scale.y >= max_size:
		#if GlobalVarables.hp <= 1:
		queue_free()
			
		if GlobalVarables.hp > 0:
			GlobalVarables.hp += -1
		
	
	# Play Victory Animation
	#if GlobalVarables.hp <= 0:
		#enemy_sprites.play("victory")
	
	

# Shoot Enemy
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("left_click") and GlobalVarables.can_shoot == true and GlobalVarables.ammo > 0 and GlobalVarables.hp > 0:
		queue_free()
		


# When Destroyed
func _on_tree_exited() -> void:
	if GlobalVarables.kills < GlobalVarables.needed_kills and scale.x < max_size and scale.y < max_size:
		GlobalVarables.score += 2
		GlobalVarables.kills += 1
		GlobalVarables.bugs_in_game += -1
		
		if GlobalVarables.s_attack_activate == false and GlobalVarables.round > 9:
			GlobalVarables.super_attack += 1
