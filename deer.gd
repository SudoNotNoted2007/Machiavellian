extends Sprite2D

var SPEED = 2.0
var neg = 1
var rot_tween
var hit = false
func _rot():
	rot_tween = create_tween()
	rot_tween.set_loops()
	rot_tween.tween_property(self,"rotation",TAU,0.4).from(0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.x = EvilBilly.pos.x+randf_range(2000.0,4000.0)
	SPEED = randf_range(2.0,5.0)
	var rand = randi_range(1,2)
	if rand == 2:
		global_position.x = -global_position.x
		flip_h = true
		neg = -neg
		SPEED *= neg
	$AudioStreamPlayer2D.stream = preload("res://punks.mp3")
	$AudioStreamPlayer2D.pitch_scale = randf_range(0.8,1.3)
	$AudioStreamPlayer2D.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if EvilBilly.hurt_count >= 20:
		$AudioStreamPlayer2D.stop()
		$AudioStreamPlayer2D.queue_free()
	SPEED = lerp(SPEED,10.0*neg,1-exp(0.5*delta))
	global_position.x += SPEED
	global_position.y = lerp(global_position.y,EvilBilly.pos.y,1-exp(-1.5*delta))


func _on_timer_timeout() -> void:
	queue_free()


func _on_deer_body_entered(body: Node2D) -> void:
	if body.name == "evilbilly" && body.s != body.States.CHARGING && hit == false:
		if body.s == body.States.PUNCH || body.s == body.States.SPIN:
			hit = true
			scale = scale*2
			$orbital_strike_spawner.queue_free()
			SPEED = 250.0 * -neg
			_rot()
		else:
			body.hurt_count += 1
			body.velocity = (body.global_position - global_position)*400.0
			body.velocity.x = clampf(body.velocity.x,-4000.0,4000.0)
			Cam.subtract = Vector2.ZERO
			body.s = body.States.STUN
			body.velocity.y = body.JUMP_VELOCITY*1.4
	
			


func _on_deer_area_entered(body: Area2D) -> void:
	if body.name == "missile" && hit == false:
		hit = true
		if get_tree().get_nodes_in_group("explosion").size() < 150:
				var e = load("res://boom.tscn").instantiate()
				get_parent().add_child(e)
				Globals.emit_signal("explode")
				e.global_position = global_position
		body.get_parent().queue_free()
		scale = scale*2
		if $orbital_strike_spawner != null:
			$orbital_strike_spawner.queue_free()
		SPEED = 250.0 * -neg
		_rot()
