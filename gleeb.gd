extends Sprite2D

var follow = null
var offsete = Vector2(randf_range(-100.0,100.0),randf_range(-200.0,200.0))
var speed = randf_range(4.5,17.5)
var missile = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rand = randf_range(6.0,12.0)
	scale = Vector2(rand,rand)
	speed = randf_range(4.5,17.5)
	Globals.connect("enable_missiles",missiles)
	if Globals.danger >= 5:
		missile = true
		
func missiles() -> void:
	missile = true
	$Timer.autostart = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if follow != null:
		global_position = lerp(global_position,follow.global_position-Vector2(0.0,800.0)+offsete,1-exp(-speed*delta))
		look_at(follow.global_position)


func _on_timer_timeout() -> void:
	var missile_rand = randi_range(1,3)
	while(missile_rand > 0):
		var m = load("res://missile.tscn").instantiate()
		get_parent().add_child(m)
		m.global_position = global_position
		missile_rand -= 1
		var rand_check = randi_range(1,4)
		if Globals.level_danger >= 6 && rand_check == 4 || Globals.level_danger == 11:
			var d = load("res://deer.tscn").instantiate()
			get_parent().add_child(d)
	$Timer.wait_time = randf_range(2.5,5.5)
	$Timer.autostart = true
