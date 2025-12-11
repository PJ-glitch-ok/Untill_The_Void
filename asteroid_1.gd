extends CharacterBody2D

const burst = preload("res://burst_effect.tscn")
var speed:int = randi_range(1,5)
var dir:Vector2 = Vector2(randi_range(-10,10),randi_range(-10,10))
var health:int = 100
var v:Vector2 = Vector2.ZERO


func _ready() -> void:
	dir /= 10
	speed *= 100
	v = speed*dir



func _physics_process(delta: float) -> void:
	rotate(3*delta)	
	velocity = v
	check_if_ded()
	move_and_slide()


func _on_shot_detector_area_entered(body: Area2D) -> void:
	
	var b_p  = body.get_parent()
	if body.name == "Player_area":
		explode(-0.25,8)
		take_damage(40)
		
		b_p.cmra_shake(100,10)
		get_kb(b_p)
		b_p.get_kb(self,900)
		b_p.apply_damage(70)
		#pow(9,9)
		

		
		
	if b_p.has_method("shot"):
		
		  # Replace with function body.
		$AnimationPlayer.play("hit")
		take_damage(90)
		get_parent().get_node("SpaceShip").cmra_shake(50,10)
		if health>=0:
			b_p.shot(self)
		
		


func explode(espeed,particlesize):
	var new_e = burst.instantiate()
	get_parent().add_child(new_e)
	self.get_node("RemoteTransform2D").remote_path = new_e.get_path()
	new_e.burst(espeed,particlesize,particlesize)


func take_damage(dmg):
	health -= dmg
	Score.score += 1.25*dmg
	
	
func check_if_ded():
	if health<=0:
		explode(-0.15,10)
		Score.asteroid1_num -=1
		queue_free()
	
func get_kb(obj):
	
	var kb_dir:Vector2 = -(obj.global_position-global_position).normalized()	
	speed += 1*100
	
	v = kb_dir*speed
	
	
