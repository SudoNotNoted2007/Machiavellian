extends Node
signal force_reset_global_pos
signal enemy_insanity_wall_check(dir)
signal kill(node)
signal updanger
signal last_stand
signal enable_missiles
signal explode
signal combo_update
var hit_stop := false
var effects : Array = [
	"explode_on_death",
]

var danger : int = 1
var level_danger : int = 1
var time : int = 156
# 1-11
func _ready() -> void:
	#emit_signal("last_stand")
	DisplayServer.window_set_size(Vector2i(1152,648))
	DisplayServer.window_set_position(DisplayServer.screen_get_size()/2)
