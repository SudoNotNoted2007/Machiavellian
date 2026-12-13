extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.connect("explode",xplode)

func xplode() -> void:
	stream = load("res://456434__j0ck0__j0ck0_old_movie_explosion.mp3")
	pitch_scale = randf_range(0.6,1.5)
	play()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position = Cam.pos
