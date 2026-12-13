extends Area2D

var sc_tw
var def_scale = scale

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$spr.modulate = Color.RED
	
	
	sc_tw = create_tween()
	#$spr.scale = def_scale+Vector2(0.5,0.8)
	sc_tw.tween_property($spr,"scale",def_scale+Vector2(0.5,1.4),0.2).set_trans(Tween.TRANS_BACK)
	_strike()
	
func _strike() -> void:
	var tween
	tween = create_tween()
	tween.tween_property(self,"modulate:a",0.0,0.6).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	await tween.finished
	queue_free()

func _on_timer_timeout() -> void:
	var col_tween
	col_tween = create_tween()
	if sc_tw:
		sc_tw.kill()
	sc_tw = create_tween()
	sc_tw.tween_property($spr,"scale",def_scale,0.3).set_trans(Tween.TRANS_CIRC)
	col_tween.tween_property($spr,"modulate",Color.ROYAL_BLUE,0.3)
	#modulate = Color.DIM_GRAY
	$CollisionShape2D.queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.name == "evilbilly" && body.s != body.States.CHARGING && body.s != body.States.STUN:
		var dir = (body.global_position-global_position).normalized()
		body.hurt_count += 1
		if body.hurt_count >= 5:
			Globals.emit_signal("last_stand")
			Globals.level_danger = 11
			Globals.emit_signal("updanger")
		body.a.play("default")
		body.velocity = (body.SPEED*2)*dir
		#if body.velocity.y > 0.0:
			#body.velocity.y = -body.velocity.y
		body.velocity.y = clampf(body.velocity.y,-2000.0,2000.0)
		#body.a.flip_h = false
		
		body.s = body.States.STUN
		#body.fire_state += 1
		#	
		#body.fire_state = clampi(body.fire_state,0,4)
		#body.get_child(4).modulate = body.color_arr[body.fire_state]
		#
		#body.SPEED = 700.0*body.fire_state*1.3
		#Cam.zoom_offset = (-Vector2(float(body.fire_state),float(body.fire_state))/2)*0.1
		#body.float_speed = -25.0-body.fire_state
		


func _on_fairness_timer_timeout() -> void:
	$fairness_timer.queue_free()
	$CollisionShape2D.disabled = false
