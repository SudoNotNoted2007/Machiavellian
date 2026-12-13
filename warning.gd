extends CanvasLayer

var a_tween
var b_tween
var c_tween = create_tween()
var sc = "res://game.tscn"
@onready var s = $Control/Sprite2D
func _anim_loop():
	a_tween = create_tween()
	b_tween = create_tween()
	a_tween.tween_property(s,"scale",Vector2(1.2,1.4),0.25).set_trans(Tween.TRANS_CUBIC)
	b_tween.tween_property(s,"skew",0.2,0.25).set_trans(Tween.TRANS_CUBIC)
	c_tween.tween_property(s,"global_position",s.global_position+Vector2(0.0,-10.0),0.25).set_trans(Tween.TRANS_CUBIC)
	a_tween.tween_property(s,"scale",Vector2(1.4,1.2),0.25).set_trans(Tween.TRANS_CUBIC)
	b_tween.tween_property(s,"skew",-0.2,0.25).set_trans(Tween.TRANS_CUBIC)
	c_tween.tween_property(s,"global_position",s.global_position+Vector2(0.0,10.0),0.25).set_trans(Tween.TRANS_CUBIC)
	a_tween.set_loops()
	b_tween.set_loops()
	c_tween.set_loops()
func _input(event: InputEvent) -> void:
	if Input.is_anything_pressed() && $Control/Label.offset_transform_position == Vector2.ZERO:
		$Control/ColorRect3.process_mode = Node.PROCESS_MODE_ALWAYS
		$Control/ColorRect3._transition_away()
		process_mode = Node.PROCESS_MODE_DISABLED
func _ready() -> void:
	
	ResourceLoader.load_threaded_request(sc)
	Globals.connect("_trans_finished",trans)
	$Control/Label.offset_transform_position = Vector2(0.0,get_window().size.y)
	#_anim_loop()
	var vis_tween
	vis_tween = create_tween()
	vis_tween.tween_property($Control/godot,"offset_transform_scale",Vector2(3.0,3.0),0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await vis_tween.finished
	$Control/AudioStreamPlayer2D.stream = load("res://godot.wav")
	$Control/AudioStreamPlayer2D.play()
	await get_tree().create_timer(0.1).timeout
	vis_tween.kill()
	$Control/Timer.wait_time = 3.0
	$Control/Timer.start()

#func _physics_process(delta: float) -> void:
	#s.global_position.y = $Control/ColorRect2.global_position.y
	#s.position.x = $Control/ColorRect2.position.x
	#$Control/godot.global_position = $Control/ColorRect2.global_position-Vector2(0.0,64.0)
	#$Control/godot.skew = -s.skew/3


func _on_timer_timeout() -> void:
	var tween_lab
	var tween_god
	tween_god = create_tween()
	tween_god.tween_property($Control/godot,"offset_transform_position",Vector2(0.0,get_window().size.y),0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	await tween_god.finished
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://title.tscn")
	$Control/godot/godot.texture = load("res://gamebybilly.png")
	$Control/AudioStreamPlayer2D.stream = load("res://frog.ogg")
	$Control/AudioStreamPlayer2D.play()
	tween_god = create_tween()
	tween_god.tween_property($Control/godot,"offset_transform_position",Vector2(0.0,0.0),0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	$Control/godot/Label.hide()
	await tween_god.finished
	await get_tree().create_timer(3.5).timeout
	tween_god = create_tween()
	tween_god.tween_property($Control/godot,"modulate",Color(1.0, 1.0, 1.0, 0.0),0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	#await tween_god.finished
	tween_lab = create_tween()
	tween_lab.tween_property($Control/Label,"offset_transform_position",Vector2.ZERO,0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween_lab.finished
	$Control/final_timer.wait_time = 15.5
	$Control/final_timer.start()


func _on_final_timer_timeout() -> void:
	var tween_labo
	tween_labo = create_tween()
	tween_labo.tween_property($Control/Label,"offset_transform_position",Vector2(0.0,get_window().size.y),0.6).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	await tween_labo.finished
	$Control/ColorRect3._transition_away()
	#Transitioner._transition_away()

func trans() -> void:
	RenderingServer.set_default_clear_color(Color.WHITE)
	#ResourceLoader.
	var res = ResourceLoader.load_threaded_get(sc) as PackedScene
	await get_tree().create_timer(0.6).timeout
	get_tree().change_scene_to_packed(res)
