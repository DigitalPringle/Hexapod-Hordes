extends Button

@onready var texture_rect: TextureRect = $TextureRect
@onready var you_died: TextureRect = $"../YouDied"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	if self.visible == true:
		get_tree().reload_current_scene()
		
		# Reset Global Varables
		GlobalVarables.pos = Vector2(20, 60)
		GlobalVarables.hp = 1
		GlobalVarables.score = 0
		GlobalVarables.round = 1
		GlobalVarables.can_shoot = true
		GlobalVarables.needed_kills = 6
		GlobalVarables.kills = 0
		GlobalVarables.ammo = 10
		GlobalVarables.spawn_speed_start = 0.8
		GlobalVarables.spawn_speed_end = 1.5
	
