extends CanvasLayer

var can_input = false
# Called when the node enters the scene tree for the first time.
func _input(event: InputEvent) -> void:
	if can_input == true && Input.is_action_just_pressed("e"):
		get_tree().change_scene_to_file("res://title.tscn")

func _on_timer_timeout() -> void:
	can_input = true
