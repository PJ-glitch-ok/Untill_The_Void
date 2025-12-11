extends CharacterBody2D




const particle = preload("res://Particle_fire.tscn")
const bullet = preload("res://bullet.tscn")
###-----------------------------------CONST--------------------------------------------------
@export_range(0,50,0.001) var Max_timer:float = 5
@export var speed:int = 1200
@export var turn_speed:int = 5
@export_range(0,10000,1) var bullet_speed:float = 900
@export_range(0,10,0.1) var bullet_despawn_time:float = 2.0
#-------VARS: @EXPORT
var s_m:int = 12
var og_sm:int = s_m
var dir:Vector2 = Vector2.ZERO
var timer:float = Max_timer
var health = 100
var mve_timer:float = 0.5
var ve_timer:float = mve_timer
var kb_force:Vector2 = Vector2.ZERO 
### ---------------VARS: INTS AND FLOATS AND VECTORS--------
var can_shoot:bool = true
var can_direction_change:bool = true
var can_blast:bool = true
var is_engine:bool = false

var is_kb:bool = false
var can_dir:bool = false
var stunned:bool = false
## ---- VARS: BOOlS--------------

###------------------------------var-----------------------------------------------------------------




func _physics_process(delta: float) -> void:
	
	velocity = dir*s_m+kb_force
	kb_force = kb_force.move_toward(Vector2.ZERO,10.0*delta*100)
	move_and_slide()
	checkifded()
	
	
	
	if not Score.isded and not stunned :
		
		if can_direction_change:
			if not is_kb or can_dir:
				dir = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
			else:
				if velocity == Vector2.ZERO:
					is_kb = false
		
		

		
		
		if Input.is_action_pressed("RotateL"):
			rotate(deg_to_rad(-turn_speed))
		
		
		if Input.is_action_pressed("RotateR"):
			rotate(deg_to_rad(turn_speed))
		
		if Input.is_action_pressed("Forward"):
			
			is_engine = false
			Blast(can_blast)
			if is_kb:
				can_dir = true
				s_m = og_sm
				can_direction_change = false
				ve_timer -= delta
				if ve_timer < 0:
					is_kb = false
					can_direction_change = true
					
					
			can_direction_change = true
			#$ShipNode.blast_off_anim()
			
		
			if timer <= 0:
				
				can_blast = true
				timer = Max_timer
			elif timer > 0:
				can_blast = false
				timer -= delta+1

			
			
		else:
			ve_timer = mve_timer
			is_engine = true
			if not is_kb:
				pass
			velocity = Vector2.ZERO

				
			$ShipNode.stop_ship_engine()
		

		
		if s_m > 0 and is_engine :
				can_direction_change = false
				s_m -= og_sm
				
		elif (not s_m > 0 and is_engine):
			can_direction_change = true

func shoot():
		var bc = bullet.instantiate()
		bc.despawn_time = bullet_despawn_time
		bc.speed = bullet_speed
		bc.rotation = rotation
		get_parent().add_child(bc)
		bc.global_position = $bullet_spawner.global_position
	
		can_shoot = false
		
func Blast(CAN:bool):
	#s_m = og_sm
	if s_m <= speed:
		
		s_m += og_sm
	if CAN:
		for i in range(1):
			var particle_clone =  particle.instantiate()
			particle_clone.global_position = $BlastOff_starter.global_position
			particle_clone.global_rotation = global_rotation
			get_parent().add_child(particle_clone)
			
			
			#particle_clone.global_position -= dir


func _process(_delta: float) -> void:
		global_position.round()
		rotation_degrees = int(rotation_degrees)
		if Input.is_action_pressed("fire") and can_shoot:
			shoot()
		if Input.is_action_just_released("fire"):
			can_shoot = true


func apply_damage(dmg):
	health -= dmg
	
	
func checkifded():
	
	if health<=0 or Score.isded:
		if health<=0:
			print("jjj")
			get_parent().get_node("CanvasLayer").get_node("Death_screen").show()
			get_parent().get_node("CanvasLayer").get_node("Score").hide()
			get_parent().get_node("CanvasLayer").get_node("Death_screen").get_node("AnimationPlayer").play("DSanim")
			get_parent().get_node("CanvasLayer").get_node("Death_screen").get_node("Score_display").text = "\n"+str(Score.score)
			health = 1
		Score.isded = true
		if Input.is_action_pressed("Click"):
			get_parent().get_node("CanvasLayer").get_node("Death_screen").get_node("AnimationPlayer").play_backwards("DSanim")
			Score.reset(self)
		
		
	
func cmra_shake(max_shake,fade_speed):
	get_node("Camera2D").apply_shake(max_shake,fade_speed)
	
	
func get_kb(obj,force):
	var kb_dir:Vector2 = -(obj.global_position-global_position).normalized()
	#is_kb = true
	dir = kb_dir
	can_dir = false
	kb_force = force*dir
	can_direction_change = false
	s_m = og_sm
	
	$stun_time.start()
	if $stun_time.time_left > 0:
		stunned = true

func _on_stun_time_timeout() -> void:
	stunned = false
	 # Replace with function body.
