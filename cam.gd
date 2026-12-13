extends Camera2D
class_name Cam
static var subtract : Vector2 = Vector2.ZERO
static var zoom_offset : Vector2 = Vector2.ZERO
var shake_vec = Vector2.ZERO
static var shake = false
var shaker = 10.0
static var pos = Vector2.ZERO
func _force():
	global_position = EvilBilly.pos
	subtract = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	Globals.connect("force_reset_global_pos",_force)
	if DisplayServer.is_touchscreen_available() == false:
		$CanvasLayer/VirtualJoystick.queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pos = global_position
	%j.global_position = %jump.global_position
	%p.global_position = %punch2.global_position
	%s.global_position = %shift.global_position
	if Globals.hit_stop == false:
		global_position.x = lerp(global_position.x,EvilBilly.pos.x-subtract.x,1-exp(-3.5*delta))
		global_position.y = lerp(global_position.y,EvilBilly.pos.y-subtract.y,1-exp(-3.5*delta))
		global_position += shake_vec
		if shake == true:
			shake_vec = Vector2(randf_range(-shaker,shaker),randf_range(-shaker,shaker))
		zoom = lerp(zoom,Vector2(0.5,0.5)+zoom_offset,1-exp(-3.5*delta))
