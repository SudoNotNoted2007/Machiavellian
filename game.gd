extends Node2D
class_name GameHandler
static var lststnd = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.connect("last_stand",last_stand)
	#Globals.emit_signal("last_stand")
var cr_tween
func last_stand():
	if lststnd == false:
		lststnd = true
		#Globals.level_danger = 11
		var final = randf_range(3,4)
		while final > 0:
			var orb = load("res://orbital_strike_spawner.tscn").instantiate()
			get_parent().add_child(orb)
			orb.global_position = EvilBilly.pos
			final -= 1
		Cam.shake = true
		cr_tween = create_tween()
		cr_tween.tween_property(self,"modulate",Color(1.0, 0.417, 0.348, 1.0),1.5)
		cr_tween.tween_property(self,"modulate",Color(1.0, 1.0, 1.0, 1.0),1.5)
		cr_tween.set_loops()

# Called every frame. 'delta' is the elapsed time since the previous frame.
