extends ColorRect
class_name Transitioner
var trans_tween
@export var T_DEFAULT := 0.0
@export var call_cube_trans := false
@export var call_slash_trans := false
var cube = load("res://cubetrans.tres")
func _ready():
	if T_DEFAULT != -373.0:
		material.set_shader_parameter("t",T_DEFAULT)
	if call_cube_trans == true:
		_transition_out()
	elif call_slash_trans == true:
		_transition_away()
func _transition_away() -> void:
	if trans_tween:
		trans_tween.kill()
	material = load("res://slashtrans.tres")
	trans_tween = create_tween()
	print("TRANSITIONER: TRANSITIONING AWAY")
	trans_tween.tween_property(self.material,"shader_parameter/t",1.0,0.6).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	await trans_tween.finished
	trans_tween.kill()
	Globals.emit_signal("_trans_finished")
func _transition_out() -> void:
	if %opening_anim != null:
		%opening_anim.play("new_animation")
	if trans_tween:
		trans_tween.kill()
	material = cube
	
	print("TRANSITIONER: TRANSITIONING OUT")
	if %opening_anim != null:
		await %opening_anim.animation_finished
		trans_tween = create_tween()
		trans_tween.tween_property(self.material,"shader_parameter/t",1.0,0.8).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
		await trans_tween.finished
		trans_tween.kill()
		Globals.emit_signal("_trans_finished")
	else:
		trans_tween = create_tween()
		trans_tween.tween_property(self.material,"shader_parameter/t",1.0,0.8).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
		await trans_tween.finished
		trans_tween.kill()
		Globals.emit_signal("_trans_finished")
