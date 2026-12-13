extends Sprite2D
var rot_tween
var rot_tween2
var def_scale = scale
var spawn_time : float = randf_range(1.8,2.5)
var gleeb = load("res://gleeb.tscn").instantiate()
var offsete = Vector2(randf_range(-1050.0,1050.0),randf_range(-50.0,50.0))
func _rot() -> void:
	
	rot_tween = create_tween()
	rot_tween2 = create_tween()
	rot_tween2.set_loops()
	rot_tween.set_loops()
	rot_tween.tween_property($Sprite2D,"rotation",TAU,0.8).from(0)
	rot_tween2.tween_property($Sprite2D2,"rotation",-TAU,1.0).from(0)
func _color():
	modulate = Color("ffff00")
	var rand = randf_range(0.0,0.2)
	var color_tween = create_tween()
	color_tween.tween_property(self,"modulate",Color.RED,spawn_time+rand)
	await color_tween.finished
	color_tween = create_tween()
	scale = scale*2
	color_tween.tween_property(self,"scale",def_scale,0.4).set_trans(Tween.TRANS_BACK)
	var st = load("res://orbital_strike.tscn").instantiate()
	get_parent().add_child(st)
	st.global_position = (global_position-Vector2(0.0,-10.0))+Vector2(randf_range(200.0,-200.0),0.0)
	await color_tween.finished
	offsete = Vector2(randf_range(-1050.0,1050.0),randf_range(-50.0,50.0))
	_color()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rand = randi_range(8.0,16.0)
	get_parent().add_child(gleeb)
	gleeb.follow = get_node(self.get_path())
	spawn_time = randf_range(0.8,5.5)
	scale = Vector2i(rand,rand)
	def_scale = scale
	_rot()
	_color()

func _physics_process(delta: float) -> void:
	global_position = lerp(global_position,EvilBilly.pos+offsete,1-exp(-8.5*delta))
# Called every frame. 'delta' is the elapsed time since the previous frame.
