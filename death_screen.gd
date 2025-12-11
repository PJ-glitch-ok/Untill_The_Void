extends Control

func _process(_delta: float) -> void:
	if Score.is_reset_called:
		print(9999)
		#if self.get_node("AnimationPlayer").current_animation_position <= 0.01:
			
		get_tree().change_scene_to_file("res://menu.tscn")
		Score.isded = false
		Score.is_reset_called = false
	
		

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	pass # Replace with function body.
