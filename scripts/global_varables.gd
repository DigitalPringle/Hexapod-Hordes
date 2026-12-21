extends Node

var pos = Vector2(20, 60)
var hp = 1
var score = 0
var round = 1
var play_bugsounds = true
var bugs_in_game = 0
var can_shoot = true
var needed_kills = 6
var kills = 0
var ammo = 10
var spawn_speed_start = 0.6
var spawn_speed_end = 1.2
var super_attack = 0
var super_attack_on = false
var s_attack_max = 100
var s_attack_activate = false
var background = "lake"

@export var next_sceene_path: String = "res://scenes/TitleScreen.tscn"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if super_attack > s_attack_max:
		super_attack = s_attack_max
