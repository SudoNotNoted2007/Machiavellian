extends AnimatedSprite2D

var start = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	set_physics_process(false)
	scale = scale*randf_range(0.8,3.0)
	self_modulate = Color.from_hsv(randf(),randf_range(0.0,0.7),0.8,0.6)
	play("default")
	start = true

func _on_animation_finished() -> void:
	if start == true:
		queue_free()
