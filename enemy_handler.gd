extends Node2D

var dir := Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if get_tree().get_nodes_in_group("enemy").size() < 130:
		var en = load("res://enemy.tscn").instantiate()
		add_child(en)
		en.add_to_group("enemy")
		en.global_position.x = EvilBilly.pos.x + randf_range(-1500.0,1500.0)
	for child in get_children():
		if child.global_position.y > 151.0:
			child.global_position.y = 140.0
		if child.health <= 0 && child.r.is_colliding() && child.dead == false:
			child._die()
			continue
		#if child.immune == true:
			#continue
		if child.type == 1:
			dir = ((EvilBilly.pos) - (child.global_position + Vector2(randf_range(-1000.0,1000.0),0.0))).normalized()
		else:
			dir = EvilBilly.pos + child.type_rand2
		for body in child.o.get_overlapping_areas():
			if body.name == "missile" || body.name == "deer":
				if child.immune == false:
					dir = (body.get_parent().global_position - child.global_position).normalized()
					child.velocity.x = dir.x*6000.0
					#child.velocity.x = (abs(child.velocity.x)) + randf_range(0.0,800.0)*body._chkdir()
					child.velocity.y = -800.0-randf_range(0.0,300.0)
					ComboCheck.combo += 1
					Globals.emit_signal("combo_update")
					child.immune = true
					child.t.wait_time = 1.0
					child.t.one_shot = true
					child.t.start()
					child.health -= 1
					#await get_tree().create_timer(randf_range(0.0,0.4)).timeout
					child.adi.stream = load("res://bonk.mp3")
					child.adi.volume_db = -30.0
					child.play_delayed()
			if body.name.contains("bomb"):
				dir = (body.get_parent().global_position - child.global_position).normalized()
				child.velocity.x = dir.x*6000.0
				#child.velocity.x = (abs(child.velocity.x)) + randf_range(0.0,800.0)*body._chkdir()
				child.velocity.y = -800.0-randf_range(0.0,300.0)
				
				child.immune = true
				child.t.wait_time = 1.0
				child.t.one_shot = true
				child.t.start()
				child.health -= 2
				#await get_tree().create_timer(randf_range(0.0,0.4)).timeout
				child.adi.stream = load("res://bonk.mp3")
				child.adi.volume_db = -30.0
				child.play_delayed()
				Globals.emit_signal("explode")
				if get_tree().get_nodes_in_group("explosion").size() < 50:
					#await get_tree().create_timer(randf_range(0.0,0.2)).timeout
					var e = load("res://boom.tscn").instantiate()
					if e != null:
						get_parent().add_child(e)
						e.add_to_group("explosion")
						e.global_position = body.global_position
				body.get_parent().queue_free()
			#continue
		for body in child.o.get_overlapping_bodies():
			if body.name == "evilbilly" && child.immune == false && body.hits < body.MAX_HITS:
				if body.s == body.States.PUNCH || body.s == body.States.SPIN:
					body.hits += 1
					#if child.health <= 0:
					#	child._die()
						#continue
					if body.s == body.States.PUNCH:
						child.health -= randi_range(2,3)
					else:
						child.health -= 1
					child.velocity.x = (body._chkdir()*abs(body.velocity.x)/2)*randf_range(0.9,1.5)
					child.velocity.x = (abs(child.velocity.x)*body._chkdir()) + randf_range(0.0,800.0)*body._chkdir()
					child.velocity.y = body.JUMP_VELOCITY-randf_range(0.0,300.0)
					dir = (EvilBilly.pos - child.global_position).normalized()
					child.immune = true
					child.t.wait_time = 1.0
					ComboCheck.combo += 1
					Globals.emit_signal("combo_update")
					child.t.one_shot = true
					child.t.start()
					#await get_tree().create_timer(randf_range(0.0,0.4)).timeout
					child.adi.stream = load("res://bonk.mp3")
					child.adi.volume_db = -30.0
					child.play_delayed()
				#continue
		#if child.health <= 0:
			#continue
		
		if child.rr.is_colliding() && dir.x > 0 || child.lr.is_colliding() && dir.x < 0:
			child.a.rotation_degrees = 0.0
			if child.immune == true:
				if child.rr.is_colliding():
					child.velocity.x= child.SPEED*2
					#print("one")
					child.move_and_slide()
					continue
					#child.velocity *= 1.2
					#print("trying")
				else:
					#print("two")
					#print(child.health)
					child.velocity.x = -child.SPEED*2
					child.move_and_slide()
					continue
					#child.velocity *= 1.2
			else:
				child.velocity.x = 0
			Globals.emit_signal("enemy_insanity_wall_check",dir)
			#print("i beg of thee")
		#	continue
		elif child.immune == false:
			#print("moving!")
			#if child.global_position.distance_to(EvilBilly.pos) > 2000.0
			#dir.x = dir.x + randf_range(-50.0,50.0)
			#child.velocity.x = lerp(child.velocity.x,child.SPEED*dir.x,1-exp(-2.5*delta))
			if child.type == 2:
				child.global_position = lerp(child.global_position,EvilBilly.pos+child.type_rand2,1-exp(child.new_speed*delta))
			else:
				#child.velocity.x = lerp(child.velocity.x,child.SPEED*dir.x,1-exp(-0.5*delta))
				child.global_position.x = lerp(child.global_position.x,EvilBilly.pos.x+child.type_rand1.x,1-exp(child.new_speed*delta))
			
			#break
		
			
		#if child.immune == true:
			
		if child.type == 2:
			if child.immune == true:
				if child.velocity.x < 0:
					child.a.rotation_degrees -= randf_range(1.5,12)
				else:
					child.a.rotation_degrees += randf_range(1.5,12)
				if not child.r.is_colliding() && not child.ur.is_colliding():
					child.velocity += child.get_gravity() * delta
				else:
					child.immune = false
			elif child.immune == false:
				
				#child.velocity.y = 0
				child.a.rotation_degrees = 0.0
				if child.ur.is_colliding():
					child.velocity.y = 100.0
		else:
			if not child.r.is_colliding() && not child.ur.is_colliding():
				child.velocity += child.get_gravity() * delta
				if child.velocity.x < 0:
					child.a.rotation_degrees -= randf_range(1.5,12)
				else:
					child.a.rotation_degrees += randf_range(1.5,12)
			elif child.immune == false:
				
				child.velocity.y = 0
				child.a.rotation_degrees = 0.0
				if child.ur.is_colliding():
					child.velocity.y = 100.0
			#child.immune = false
			
		
		
		
		child.move_and_slide()
		#print("MOVING")
