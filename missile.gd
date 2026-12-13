extends CharacterBody2D


const SPEED = 2000.0
const JUMP_VELOCITY = -400.0
var dir = EvilBilly.pos
var moving = true
func _physics_process(delta: float) -> void:
	# Add the gravity.
	#for body in $missile.get_overlapping_bodies():
	#	if body.name == "evilbilly" && body.s != body.States.CHARGING && body.s != body.States.STUN :
	#		if body.s == body.States.PUNCH || body.s == body.States.SPIN:
	#			queue_free()
	#		else:
	#			print("HI???")
	#			var dir = (body.global_position-global_position).normalized()
	#			
	#			##body.hurt_count += 1
	#			#if body.hurt_count >= 5:
	#			#	Globals.emit_signal("last_stand")
	#			#	Globals.level_danger = 11
	#			#	Globals.emit_signal("updanger")
	#			body.a.play("default")
	#			body.velocity = (body.SPEED)*dir
	#			#if body.velocity.y > 0.0:
	#				#body.velocity.y = -body.velocity.y
	#			body.velocity.y = clampf(body.velocity.y,-2000.0,2000.0)
	#			#body.a.flip_h = false
	#			
	#			#body.s = body.States.STUN
	#			#body.fire_state += 1
	#			#	
	#			#body.fire_state = clampi(body.fire_state,0,4)
	#			#body.get_child(4).modulate = body.color_arr[body.fire_state]
	#			#
	#			#body.SPEED = 700.0*body.fire_state*1.3
	#			#Cam.zoom_offset = (-Vector2(float(body.fire_state),float(body.fire_state))/2)*0.1
	#			#body.float_speed = -25.0-body.fire_state
	#
	global_rotation = lerp_angle(global_rotation,(EvilBilly.pos-global_position).angle(),1-exp(-6.5*delta)) 
	velocity = lerp(velocity,SPEED * transform.x,1-exp(-0.1)*delta)
	#for body in $ouch.get_overlapping_areas():
	#	if body.get_parent().name != "evilbilly" && body.get_parent() is CharacterBody2D:
	#		print("hi")
	#		body.get_parent().velocity.y = randf_range(-1500.0,-1000.0)
	#		body.get_parent().move_and_slide()
	#		body.get_parent().immune = true
	#		body.get_parent().t.wait_time = 1.0
	#		body.get_parent().t.one_shot = true
	#		body.get_parent().t.start()
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	$ouch/CollisionShape2D.disabled = false
	$Timer.start()


func _on_timer_timeout() -> void:
	
	$ouch/CollisionShape2D.disabled = true
	# explode vfx here
	queue_free()


#func _on_ouch_body_entered(body: Node2D) -> void:
#	#body.velocity = (global_position-body.global_position)*1000.0
#	if body.name == "evilbilly" && body.s != body.States.CHARGING && body.s != body.States.STUN:
#		if body.s == body.States.PUNCH || body.s == body.States.SPIN:
#				queue_free()
#		else:
#			var dir = (body.global_position-global_position).normalized()
#			body.hurt_count += 1
#			if body.hurt_count >= 5:
#				Globals.emit_signal("last_stand")
#				Globals.level_danger = 11
#				Globals.emit_signal("updanger")
#			body.a.play("default")
#			body.velocity = (body.SPEED)*dir
#			#if body.velocity.y > 0.0:
#				#body.velocity.y = -body.velocity.y
#			body.velocity.y = clampf(body.velocity.y,-2000.0,2000.0)
#			#body.a.flip_h = false
#			
#			#body.s = body.States.STUN
#			#body.fire_state += 1
#			#	
#			#body.fire_state = clampi(body.fire_state,0,4)
#			#body.get_child(4).modulate = body.color_arr[body.fire_state]
#			#
#			#body.SPEED = 700.0*body.fire_state*1.3
#			#Cam.zoom_offset = (-Vector2(float(body.fire_state),float(body.fire_state))/2)*0.1
#			#body.float_speed = -25.0-body.fire_state


func _on_ouch_area_entered(body: Area2D) -> void:
	if body.get_parent().name.contains("enemy") && body.get_parent() is CharacterBody2D && body.get_parent().immune == false:
		print("hi")
		body.get_parent().velocity.y = randf_range(-1500.0,-800.0)
		body.get_parent().immune = true
		body.get_parent().t.wait_time = 1.0
		body.get_parent().health -= 1
		body.get_parent().t.one_shot = true
		body.get_parent().t.start()
		body.get_parent().play_delayed()
