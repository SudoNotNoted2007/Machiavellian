extends CanvasLayer
class_name KillsTracker

# Called when the node enters the scene tree for the first time.
#var pos_tw
var rot_tw
var sc_tw
var kills : int = 0
var vec_math_cache : Vector2 = Vector2(randf_range(0.8,1.3),randf_range(0.8,1.3))
func kill() -> void:
	kills += 1
	$Label.text = "DREAMERS AWOKEN: " + str(kills)
	#if pos_tw:
	#	pos_tw.kill()
	if rot_tw:
		rot_tw.kill()
	if sc_tw:
		sc_tw.kill()
	sc_tw = create_tween()
	#pos_tw = create_tween()
	rot_tw = create_tween()
	$Label.offset_transform_rotation = randf_range(-0.15,0.15)
	rot_tw.tween_property($Label,"offset_transform_rotation",0.0,0.2)
	vec_math_cache = Vector2(randf_range(0.8,1.3),randf_range(0.8,1.3))
	$Label.offset_transform_scale = vec_math_cache
	sc_tw.tween_property($Label,"offset_transform_scale",Vector2(1.0,1.0),0.4).set_trans(Tween.TRANS_BACK)
var sc_tw2
func _upd_lab2 () -> void:
	if $AudioStreamPlayer2D.is_playing() == true:
		$AudioStreamPlayer2D.stop()
	$AudioStreamPlayer2D.stream = load("res://siren-end.mp3")
	$AudioStreamPlayer2D.pitch_scale = randf_range(0.7,1.2)
	$AudioStreamPlayer2D.play()
	if sc_tw2:
		sc_tw2.kill()
	sc_tw2 = create_tween()
	$Label2.offset_transform_scale = vec_math_cache*2
	sc_tw2.tween_property($Label2,"offset_transform_scale",Vector2(1.0,1.0),0.4).set_trans(Tween.TRANS_BACK)
	
	$Label2.text = "DANGER " + str(Globals.level_danger)
func _ready() -> void:
	#_upd_lab2()
	$Label.text = "DREAMERS AWOKEN: " + str(kills)
	set_process(false)
	set_physics_process(false)
	Globals.connect("kill",kill)
	Globals.connect("updanger",_upd_lab2)
	Globals.emit_signal("updanger")
