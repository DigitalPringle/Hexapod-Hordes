extends Control

@onready var enemy_spawner: Control = $"."
@onready var area_2d: Area2D = $Area2D
@onready var enemy_sprites: AnimatedSprite2D = $EnemySprites
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var collision: CenterContainer = $Collision
@onready var enemy_collision: GridContainer = $EnemyCollision


var speed = 0.01
var max_size = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#position += Vector2(-75, 100)
	
	#position = GlobalVarables.pos
	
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
	if GlobalVarables.kills >= GlobalVarables.needed_kills:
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
		GlobalVarables.score += 1
		GlobalVarables.kills += 1
