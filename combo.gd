extends Label
class_name ComboCheck

# Called when the node enters the scene tree for the first time.
var cw_tween
static var combo : int = 0
var combo_tiers : int = 0
@onready var txt: TextureRect = $"../TextureRect"
func _loop() -> void:
	cw_tween = create_tween()
	var time = 1.0
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.1,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.2,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.3,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.4,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.5,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.6,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.7,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.8,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(0.9,0.5,1.0),time)
	cw_tween.tween_property(self,"self_modulate",Color.from_hsv(1.0, 0.5, 1.0, 1.0),time)
	cw_tween.set_loops()
func upd()-> void:
	if combo > 2100:
		combo = 0
		txt.hide()
		txt.texture = load("res://combos1.png")
		combo_tiers += 1
		if Globals.danger < 11:
			Globals.danger += 1
		
	combo += 1
	if combo_tiers == 0:
		text = "COMBO " + str(combo)
	else:
		text = "COMBO " + str(combo) + "x" + str(combo_tiers)
	if combo < 300:
		if combo >= 100:
			txt.show()
			txt.texture = load("res://combos1.png")
	elif combo < 500:
		txt.show()
		txt.texture = load("res://combos2.png")
	elif combo < 700:
		txt.show()
		txt.texture = load("res://combos3.png")
	elif combo < 900:
		txt.show()
		txt.texture = load("res://combos4.png")
	elif combo < 1100:
		txt.show()
		txt.texture = load("res://combos5.png")
	elif combo < 1300:
		txt.show()
		txt.texture = load("res://combos6.png")
	elif combo < 1500:
		txt.show()
		txt.texture = load("res://combos7.png")
	elif combo < 1700:
		txt.show()
		txt.texture = load("res://combos8.png")
	elif combo < 1900:
		txt.show()
		txt.texture = load("res://combos9.png")
	
	$Timer.wait_time = 5.0
	$Timer.one_shot = true
	$Timer.start()
func _ready() -> void:
	Globals.connect("combo_update",upd)
	_loop()
	#pass # Replace with function body.


func _on_timer_timeout() -> void:
	combo = 0
	combo_tiers = 0
