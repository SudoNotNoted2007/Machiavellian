extends CanvasLayer
class_name GameTimer
var passed_time : int = 0
var minutes = Globals.time / 60
var level_danger_inc_time = 15
var seconds = fmod(Globals.time, 60)
func _format_seconds(time : float, _use_milliseconds : bool):
	minutes = Globals.time / 60
	seconds = fmod(Globals.time, 60)
	

	return "%02d:%02d" % [minutes, seconds]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PanelContainer/Label.text = _format_seconds(Globals.time,false)


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_timer_timeout() -> void:
	Globals.time -= 1
	passed_time += 1
	if Globals.time <= 0:
		queue_free()
	level_danger_inc_time -= 1
	if level_danger_inc_time <= 0:
		level_danger_inc_time = 15
		
		if Globals.level_danger < 10 || GameHandler.lststnd == true && Globals.level_danger < 11:
			Globals.level_danger += 1
			
			Globals.emit_signal("updanger")
			if Globals.level_danger < 11 && Globals.level_danger % 2 == 0:
				var orb = load("res://orbital_strike_spawner.tscn").instantiate()
				get_parent().add_child(orb)
				orb.global_position = EvilBilly.pos
			if Globals.level_danger >= 5:
				Globals.emit_signal("enable_missiles")
	$PanelContainer/Label.text = _format_seconds(Globals.time,false)
