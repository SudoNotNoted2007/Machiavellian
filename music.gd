extends AudioStreamPlayer2D
#class_name MusicPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.connect("last_stand",last_stand)
	stream = preload("res://assets/Froggy Dreams Never Die.mp3")
	play()

func last_stand() -> void:
	pitch_scale = 1.15
func _on_finished() -> void:
	stream = preload("res://assets/Froggy Dreams Never Die.mp3")
	play()
