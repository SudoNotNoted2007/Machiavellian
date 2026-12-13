extends CharacterBody2D
class_name EvilBilly
static var pos := Vector2.ZERO
var jumps : int = 0
var SPEED = 700.0
var fire_state : int = 0
var float_speed : float = -25.0
var slowdown_force : float = -1.5
static var hurt_count : int = 0
var hits : int = 0
const MAX_HITS : int = 999
# 0 = nun
var bounces : int = 0
const JUMP_VELOCITY : float = -800.0
enum States {IDLE, READY_PUNCH, PUNCH,SPIN,WALL_BOUNCE, CHARGING,DASH,DASH_END,STUN}
var s = States.STUN
static var dir_faced = 1
var lerp_look = Vector2.ZERO
const MAX_JUMPS : int = 2
@onready var ray: RayCast2D = $RayCast2D
@onready var chrg : Timer = $charge_timer
@onready var a : AnimatedSprite2D = $Sprite2D
var default_scale = Vector2(1.0,1.0)
var color_arr = [
				Color(0.0, 1.0, 1.0, 0.533),
				Color(0.352, 0.729, 0.0, 0.502),
				Color(0.59, 0.374, 1.0, 0.5),
				Color(0.768, 0.597, 0.0, 0.502),
				Color(1.0, 0.0, 0.0, 0.502),
				
			]
# Called when the node enters the scene tree for the first time.
func _chkdir() -> int:
	if a.flip_h == false:
		return 1
	else:
		return -1
func _ready() -> void:
	#_animate()
	default_scale = a.scale
	

var anim_tween
func _determine_flips(dirx) -> void:
	if dirx > 0:
		a.flip_h = false
	if dirx < 0:
		a.flip_h = true
var f_tween
func _animate_fire(scalar : Vector2 = Vector2(3.5,2.6)):
	$fire.scale = scalar
	if f_tween:
		f_tween.kill()
	f_tween = create_tween()
	#var object = obj
	f_tween.tween_property($fire,"scale",Vector2(3.0+((fire_state*0.1)+0.4),3.0+((fire_state*0.1)+0.4)),0.4).set_trans(Tween.TRANS_BACK)
func _animate_scale(scalar : Vector2 = Vector2(2.5,1.6)):
	a.scale = scalar
	if anim_tween:
		anim_tween.kill()
	anim_tween = create_tween()
	#var object = obj
	anim_tween.tween_property(a,"scale",default_scale,0.4).set_trans(Tween.TRANS_BACK)
	
func _grab_fire_state_zoom_offset() -> Vector2:
	return (-Vector2(float(fire_state),float(fire_state))/2)*0.1

func _input(event: InputEvent) -> void:
	if s != States.STUN:
		if Input.is_action_just_pressed("shift") && s != States.CHARGING && s != States.DASH && s != States.DASH_END:
			float_speed = -10.0
			velocity.y = 0.0
			
			
			a.skew = 0.0
			slowdown_force = -4.5
			velocity.y += JUMP_VELOCITY/2
			_animate_scale(Vector2(1.5,2.5))
			#if ray.is_colliding():
				#velocity.y = float_speed*2
			s = States.CHARGING
			Cam.subtract = Vector2.ZERO
			#Globals.emit_signal("force_reset_global_pos")
			#Globals.emit_signal("force_reset_global_pos")
			chrg.wait_time = 0.1*fire_state + 0.1
			Cam.zoom_offset = _grab_fire_state_zoom_offset() + Vector2(0.1,0.1)#Vector2(0.2,0.2)
			chrg.one_shot = true
			chrg.start()
		if Input.is_action_just_pressed("e") && s == States.IDLE && s != States.CHARGING:
			
			
			
			s = States.READY_PUNCH
			
			hits = 0
			slowdown_force = -2.5
			#Cam.zoom_offset = _grab_fire_state_zoom_offset()+Vector2(0.2,0.1)
			#Cam.subtract = Vector2.ZERO
			chrg.wait_time = 0.3
			chrg.one_shot = true
			chrg.start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if hurt_count >= 20:
		
		get_tree().change_scene_to_file("res://loss.tscn")
	pos = global_position
	dir_faced = _chkdir()
	#if s != States.CHARGING:
	if ray.is_colliding():
		if s == States.STUN && velocity.y > 0.0:
			s = States.IDLE
		if s != States.SPIN:
			velocity.y += float_speed
			if jumps != 0 && velocity.y > 0.0:
				
				#velocity.y = 0
				velocity.y += float_speed*15
				_animate_scale(Vector2(2.4,1.5))
		jumps = 0
		#bounces = 0
	$fire.skew = lerp($fire.skew,a.skew,1-exp(-2.5*delta))
	if !ray.is_colliding() || jumps > 0:
		
		#if velocity.y <= 0.0:
		if s != States.DASH && s != States.DASH_END && s != States.SPIN:
			velocity += (get_gravity()*delta)
		else:
			velocity += (get_gravity()*1.5)*delta
		#else:
			#velocity += (get_gravity())*delta
	var direction : = Input.get_axis("left","right")
	a.skew = lerp(a.skew,0.4*direction,1-exp(-2.5*delta))
	#a.rotation_degrees = clampf(a.rotation_degrees,-25.0,25.0)
	if Input.is_action_just_pressed("ui_accept") && s != States.STUN && jumps < MAX_JUMPS && s != States.CHARGING && s != States.READY_PUNCH:
		jumps += 1
		
		velocity.y = JUMP_VELOCITY
		if s == States.PUNCH || s == States.SPIN:
			s = States.IDLE
			a.play("default")
		#Globals.hit_stop = true
	if s == States.IDLE || s == States.STUN:
		if is_on_wall():
			if s == States.STUN:
				s = States.IDLE
				return
				
			velocity.x += (SPEED)*-_chkdir()
			_animate_scale(Vector2(1.5,3.5))
		if s == States.IDLE:
			a.play("default")
			#if !is_on_floor():
				#velocity += get_gravity() * delta
			Cam.subtract = -velocity/2
			#Cam.subtract.y = -velocity.y/4
			#Cam.subtract = clamp(Cam.subtract,-Vector2(1100.0,1100.0),Vector2(1100.0,1100.0))
			_determine_flips(velocity.x)
			velocity.x = lerp(velocity.x,SPEED*direction,1-exp(-2.2*delta))
	if s == States.PUNCH:
		Cam.subtract = -velocity/4
		if is_on_wall():
			
			velocity.x = SPEED*0.8*-_chkdir()
			bounces = 0
			
			velocity.y += (JUMP_VELOCITY/2)*fire_state+1
			
	var directio = Input.get_vector("left","right","up","down")
	if directio.y >= 0.5  && s != States.CHARGING && s != States.DASH && s != States.READY_PUNCH && s != States.SPIN:
		if Input.is_action_just_pressed("down") && DisplayServer.is_touchscreen_available() == false || DisplayServer.is_touchscreen_available() == true:
			s = States.SPIN
			a.play("spin")
			a.flip_h = false
			hits = 0
			bounces = 0
			velocity.x += (SPEED/12)*_chkdir()
			velocity.y += -JUMP_VELOCITY
			Cam.zoom_offset = _grab_fire_state_zoom_offset()-Vector2(0.05,0.05)
			velocity.x = clampf(velocity.x,-16000.0,16000.0)
		
		
		
		
		
		
		motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	if s == States.SPIN:
		Cam.subtract = -velocity/2.8
		a.look_at(global_position+velocity)
		if is_on_wall():
			_animate_fire(Vector2(2.5,3.5))
			_animate_scale(Vector2(randf_range(1.5,3.5),randf_range(.5,3.5)))
			velocity = velocity.bounce(get_last_slide_collision().get_normal())*0.9
			velocity.y *= 1.1
			#jumps = 1
			if bounces >= 2:
				s = States.IDLE
				a.play("default")
			bounces += 1
	else:
		
		motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
	if s == States.DASH:
		Cam.subtract = -velocity/2
	
	#if s == States.PUNCH:
		#Cam.subtract.y = -velocity.y/1.2
		#if s != States.IDLE:
			#velocity.x = 0.0
		a.play("blastoff")
		
		#print(a.rotation)
		#if a.rotation
		lerp_look = lerp(lerp_look,velocity,1-exp(-4.5*delta))
		
		#_determine_flips(directio.x)
		a.flip_h = false
		velocity.x = 400.0*directio.x
		if directio:
			a.look_at(global_position+lerp_look)
		else:
			a.rotation_degrees = lerp(a.rotation_degrees,-90.0,1-exp(-2.5*delta))
		#if a.rotation_degrees >= 180.0:
			#a.flip_v = true
		#else:
			#a.flip_v = false
		if Input.is_action_just_pressed("shift"):
			s = States.DASH_END
	if s == States.DASH_END:
			a.play("default")
			Cam.subtract = _grab_fire_state_zoom_offset()-Vector2(0.3,0.3)
			Globals.emit_signal("force_reset_global_pos")
			SPEED = 700.0*fire_state
			a.skew = 0.0
			fire_state -= 1
			
			_animate_fire()
			fire_state = clampi(fire_state,0,3)
			$fire.modulate = color_arr[fire_state]
			_animate_scale()
			if abs(int(a.rotation_degrees)) < 2:
				velocity.y = JUMP_VELOCITY*1.3
			else:
				velocity = a.transform.x*SPEED*1.3
			velocity.y = clampf(velocity.y,-3000.0,9000)
			s = States.IDLE
			Cam.zoom_offset = _grab_fire_state_zoom_offset()
	if s != States.DASH:
		a.rotation_degrees = lerpf(a.rotation_degrees,0.0,1-exp(-2.5*delta))
	if s == States.CHARGING || s == States.READY_PUNCH || s == States.PUNCH:
		velocity.x = lerp(velocity.x,0.0,1-exp(slowdown_force*delta))
		
		if abs(velocity.x) <= (SPEED*1+fire_state)/2 && s == States.PUNCH && !is_on_wall():
			print("hi")
			s = States.IDLE
		#velocity += (get_gravity()*0.5)*delta
	
	if Globals.hit_stop == false:
		move_and_slide()
func _on_charge_timer_timeout() -> void:
	#if s == States.PUNCH:
		#
	if s != States.READY_PUNCH:
		if Input.is_action_pressed("shift") && fire_state > 0:
			lerp_look = velocity
			float_speed = -30.0-fire_state*3
			Cam.zoom_offset = _grab_fire_state_zoom_offset()-Vector2(0.1,0.1)
			velocity.y += 100.0
			_animate_scale(Vector2(2.2,2.4))
			s = States.DASH
		else:
			_animate_scale()
			_animate_fire(Vector2(4.5,4.5))
			
			a.skew = 0.0
			fire_state += 1
			
			fire_state = clampi(fire_state,0,4)
			$fire.modulate = color_arr[fire_state]
			
			SPEED = 700.0*fire_state*1.3
			Cam.zoom_offset = (-Vector2(float(fire_state),float(fire_state))/2)*0.1
			float_speed = -25.0-fire_state
			velocity.y += 100.0
			#ray.target_position.y = (110.0*fire_state)
			#if fire_state > 1:
			#	ray.target_position.y *= 0.35
			print(fire_state)
			
			await get_tree().create_timer(0.3).timeout
			
			s = States.IDLE
			print("STATE CHANGE")
	else:
		s = States.PUNCH
		#print("hi")
		Cam.zoom_offset = _grab_fire_state_zoom_offset()
		velocity.x = ((SPEED)+abs(velocity.x))*(1.4*((fire_state+1)*0.6))*_chkdir()
		slowdown_force = -1.8
		
		
		fire_state -= 1
			
		fire_state = clampi(fire_state,0,4)
		$fire.modulate = color_arr[fire_state]
		if fire_state > 0:
			SPEED = 700.0*fire_state*1.3
		else:
			SPEED = 700.0
		Cam.zoom_offset = (-Vector2(float(fire_state),float(fire_state))/2)*0.1
		float_speed = -25.0-fire_state
		velocity.y += 100.0
		#if fire_state > 0:
		#	fire_state -= 1
		#		
		#	fire_state = clampi(fire_state,0,3)
		#	if fire_state == 0:
		#		SPEED = 700.0
		#	else:
		#		
		#		
		#		SPEED = 700.0*fire_state*1.3
		#	$fire.modulate = color_arr[fire_state]
		#	Cam.zoom_offset = (-Vector2(float(fire_state),float(fire_state))/2)*0.1
		#	float_speed = -25.0-fire_state
		return
func hurt() -> void:
	
	print("hurt")
