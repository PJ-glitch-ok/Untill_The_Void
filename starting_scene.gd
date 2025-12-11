extends Node2D

var can_switch_scene:bool = false

func _process(_delta: float) -> void:
	
	if can_switch_scene:
		if Input.is_action_pressed("click"):
			$AnimationPlayer.play("Startinganim2_fading")
			$ParallaxBackground2/ParallaxLayer2/TextureRect.modulate.a -= 0.032

			

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Startinganim2":
		can_switch_scene = true
	else:
		
		queue_free()
		get_tree().change_scene_to_file("res://menu.tscn")
		
