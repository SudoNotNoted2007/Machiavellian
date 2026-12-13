extends Sprite2D
var rot_tween
var rot_tween2
func _rot() -> void:
	
	rot_tween = create_tween()
	rot_tween2 = create_tween()
	rot_tween2.set_loops()
	rot_tween.set_loops()
	rot_tween.tween_property($Sprite2D,"rotation",TAU,0.8).from(0)
	rot_tween2.tween_property($Sprite2D2,"rotation",-TAU,1.0).from(0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	set_physics_process(false)
	_rot()
