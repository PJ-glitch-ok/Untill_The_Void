extends Node2D

var v:Vector2 = Vector2.ZERO
var s:Vector2 = Vector2.ZERO
#func _physics_process(delta: float) -> void:


func burst(ss,SX,SY):
	var dir = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
	#$AnimationPlayer.play("Testing2")
	v = dir*10
	global_scale = Vector2(8,8)
	s = Vector2(-0.1,-0.1)
	for child in $Burstparticles_holder.get_children():
		child.scale = child.scale/5
		child.bust(ss,SX,SY)
	
	
	#global_scale += Vector2(10,10)
	#$Burstparticles_holder.global_position = pos
	
func _physics_process(_delta: float) -> void:
	#$Burstparticles_holder/BurstP_1.global_position += v
	#global_scale += s
	pass

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	queue_free() # Replace with function body.
