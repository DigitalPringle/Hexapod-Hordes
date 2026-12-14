extends Node2D

@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@onready var shoot_time: Timer = %ShootTime
@onready var video_background: VideoStreamPlayer = %VideoBackground


var enemy_type = LADYBUG
var enemy = "MAIN"
var enemy_number = 0
var spawn_pos = Vector2(0, 0)
var spawn_enemies = true

const LADYBUG = preload("uid://du8hiwsxhthku")
const FLY = preload("uid://bscokjrqhngmr")
const DRAGONFLY = preload("uid://cc87stkvbciag")
const WASP = preload("uid://dev4iw7p3olry")
const SHOOTER_BULLET = preload("uid://jy4l5i0veeel")
const SHIELDBUG_ENEMY = preload("uid://cnustx468fojx")



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(GlobalVarables.pos)
	



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalVarables.kills >= GlobalVarables.needed_kills and !enemy_spawn_timer.is_stopped():
		enemy_spawn_timer.stop()
		#GlobalVarables.needed_kills = GlobalVarables.needed_kills*2
	
	if enemy_spawn_timer.is_stopped() and GlobalVarables.s_attack_activate == false and spawn_enemies == true:
		enemy_spawn_timer.start()
		pass
	
	if enemy_number <= 4:
		enemy_type = LADYBUG
	
	if enemy_number == 5:
		enemy_type = FLY
	
	if enemy_number == 6 or enemy_number == 7 or enemy_number == 8:
		enemy_type = SHIELDBUG_ENEMY
	
	if enemy_number == 9 or enemy_number == 10:
		enemy_type = WASP
	
	if enemy_number == 11 or enemy_number == 12:
		enemy_type = DRAGONFLY


func _on_enemy_spawn_timer_timeout() -> void:
		if GlobalVarables.hp > 0 and GlobalVarables.s_attack_activate == false:
			# Set Spawn Posistion
			var spawn_pos = Vector2(randi_range(-344, 344.), randi_range(-44.0, -170))
			
			# Enemy Type Randomizer
			if GlobalVarables.round < 2:
				enemy_number = randi_range(0, 4)
				
			if !GlobalVarables.round < 2 and GlobalVarables.round < 3:
				enemy_number = randi_range(0, 5)
				
			if !GlobalVarables.round < 3 and GlobalVarables.round < 4:
				enemy_number = randi_range(0, 8)
				
			if !GlobalVarables.round < 4 and GlobalVarables.round < 5:
				enemy_number = randi_range(0, 10)
				
			if GlobalVarables.round >= 5:
				enemy_number = randi_range(0, 12)
			
			
			# Set Global Pos To Spawn Position
			GlobalVarables.pos = spawn_pos
			print(GlobalVarables.pos)
			
			# Spawn Enemy
			var enemy_copy = enemy_type.instantiate()
			add_child(enemy_copy)
			
			# Set Wait Time
			enemy_spawn_timer.wait_time = randf_range(GlobalVarables.spawn_speed_start, GlobalVarables.spawn_speed_end)
			enemy_spawn_timer.start()
			
