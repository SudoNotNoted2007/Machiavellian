extends Node2D
class_name OrbitalStrikeHandler

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	set_physics_process(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
