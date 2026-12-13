extends CharacterBody2D


var SPEED := 300.0
const JUMP_VELOCITY = -400.0
var new_speed : float = randf_range(-1.5,-10.5)
var health : int = 5
var type_rand2 = Vector2(randf_range(-800.0,800.0),randf_range(-100.0,100.0))
var type_rand1 = Vector2(randf_range(-800.0,800.0),0.0)
var type: int = randi_range(1,2) 
var immune : bool = false
var dead = false
@onready var a = $Sprite2D
@onready var r = $down
@onready var ur = $up
@onready var rr = $right
@onready var lr = $left
@onready var o = $"ouch-area"
@onready var t = $Timer
#@onready var i = $inside_ground_check
@onready var h = $"hit_area"
@onready var adi = $AudioStreamPlayer2D
var ready_hurt : float = 0.0
func _die() -> void:
	if dead == false:
		var rand = randi_range(1,4)
		if Globals.level_danger >= 8 && get_tree().get_nodes_in_group("bomb").size() < 30 && rand == 4:
			#var b = load("res://bomb.tscn").instantiate()
			#get_parent().get_parent().add_child(b)
			#b.global_position = global_position-Vector2(0.0,1000.0)
			var dir = (EvilBilly.pos - global_position)
			if global_position > EvilBilly.pos:
				velocity.x = dir.x*-6000.0
			else:
				velocity.x = dir.x*6000.0
			#print(b)
			if get_tree().get_nodes_in_group("explosion").size() < 150:
				var e = load("res://boom.tscn").instantiate()
				get_parent().get_parent().add_child(e)
				Globals.emit_signal("explode")
				e.global_position = global_position
		Globals.emit_signal("kill")
		
		process_mode =Node.PROCESS_MODE_DISABLED
		#await get_tree().create_timer(randf_range(0.2,0.4)).timeout
		
		queue_free()
		
var timer = Timer.new()
func play_delayed() -> void:
	timer = Timer.new()
	timer.wait_time = randf_range(0.0,0.4)
	timer.connect("timeout",play_delay_finish)
	timer.one_shot = true
	add_child(timer)
	timer.start()
	#timer_ref = timer
func play_delay_finish () -> void:
	adi.play()
	if dead == false && timer != null:
		timer.queue_free()
#	timer_ref.queue_free()
func prnt() -> void:
	print("hi")
func _check(dir) -> void:
	if rr.is_colliding() && dir.x >= 0 || lr.is_colliding() && dir.x <= 0:
			Globals.emit_signal("enemy_insanity_wall_check")
			if immune == true:
				if rr.is_colliding():
					velocity.x= SPEED*2
					print("one")
					move_and_slide()
					#continue
					#velocity *= 1.2
					#print("trying")
				else:
					print("two")
					#print(health)
					velocity.x = -SPEED*2
					move_and_slide()
					#continue
					#velocity *= 1.2
			else:
				velocity.x = 0
func _ready() -> void:
	#Globals.connect("enemy_insanity_wall_check",_check)
	modulate = Color.from_hsv(randf(),randf_range(0.0,0.4),0.9)
	SPEED = randf_range(200.0,800.0)
	var default_scale = scale
	health = randi_range(5,10) + Globals.danger
	health = 2
	scale = Vector2(randf_range(default_scale.x-0.4,default_scale.x+0.4),randf_range(default_scale.y-0.4,default_scale.y+0.4))
	#get_slide_collision(0)
	#r.get_collision_normal()
	#get_last_slide_collision()

func _on_timer_timeout() -> void:
	if type == 1:
		immune = false

#
#func _on_audio_stream_player_2d_finished() -> void:
#	if dead == true:
#		#print($AudioStreamPlayer2D.stream)
#		#$AudioStreamPlayer2D.queue_free()
#		queue_free()
