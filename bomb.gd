extends RigidBody2D


# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	set_process(false)
#	#set_physics_process(false)
#func _physics_process(_delta: float) -> void:
#	for body in $Area2D.get_overlapping_areas():
#		if body.get_parent().name != "evilbilly" && body.get_parent().name.contains("enemy") && body.get_parent() is CharacterBody2D:
#			print("hi")
#			var dir = (body.get_parent().global_position - global_position).normalized()
#			body.get_parent().velocity = dir*2000.0
#			body.get_parent().velocity.y = randf_range(-1500.0,-800.0)
#			#body.get_parent().velocity 
#			body.get_parent().immune = true
#			body.get_parent().t.wait_time = 1.0
#			body.get_parent().health -= 5
#			body.get_parent().t.one_shot = true
#			body.get_parent().t.start()
#			body.get_parent().play_delayed()
#			queue_free()
#
#func _on_area_2d_area_entered(body: Area2D) -> void:
#	if body.get_parent().name != "evilbilly" && body.get_parent().is_in_group("enemy") && body.get_parent() is CharacterBody2D && body.get_parent().immune == false:
#		print("hi")
#		var dir = (body.get_parent().global_position - global_position).normalized()
#		body.get_parent().velocity = dir*2000.0
#		body.get_parent().velocity.y = randf_range(-1500.0,-800.0)
#		#body.get_parent().velocity 
#		body.get_parent().immune = true
#		body.get_parent().t.wait_time = 1.0
#		body.get_parent().health -= 1
#		body.get_parent().t.one_shot = true
#		body.get_parent().t.start()
#		body.get_parent().play_delayed()
#		queue_free()
