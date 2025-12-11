extends Control


var Buttons_list:Array = ["PLAY","STATS"]
var current_button:int = 0
var can_press:bool = true
var can_switch_scene:bool = true

func _on_next_r_pressed() -> void:
	change_to_right()


func _on_next_l_pressed() -> void:
	change_to_left()


func _process(_delta: float) -> void:
	
	
	$Container/NEXT_R.size = Vector2(195,209)
	$Container/NEXT_R.position = Vector2(903,248)
	$Container/NEXT_L.position = Vector2(47,248)
	$Container/NEXT_L.size = Vector2(195,209)
	
	if Input.is_action_pressed("ui_left"):
		if can_press:
			change_to_left()
			can_press = false
	elif Input.is_action_pressed("ui_right"):
		if can_press:
			change_to_right()
			can_press = false
	else:
		can_press = true
	
	
	if is_instance_valid(get_node("ColorRect")):
		
		for button in $Container/ColorRect2.get_children():
			
			if current_button <= Buttons_list.size()-1:
				
				
				if button.name == Buttons_list[current_button]:
					button.show()
					button.size = Vector2(366.0,209)
					button.position = Vector2(408,248)
				else:
					button.hide()
			#if $AnimationPlayer.is_playing():		
				#if $AnimationPlayer.current_animation_position	== 0.5:
					#print("jjjjjjjjjjjjj")
					#queue_free()
					#print(get_tree())
					#get_tree().change_scene_to_file("res://world.tscn") 
			if $AnimationPlayer.is_playing():				
				if $AnimationPlayer.current_animation_position	>= 0.9 and can_switch_scene:

					get_tree().change_scene_to_file("res://world.tscn") 
					can_switch_scene = false
					#queue_free()
			
		
func _on_play_pressed() -> void:
	get_node("AnimationPlayer").play("fadein")




func change_to_right():
	current_button += 1 
	if current_button > Buttons_list.size()-1:
		current_button = 0

func change_to_left():
	if current_button == 0:
		current_button = 1
	elif current_button == 1:
		current_button = 0
	print(current_button)
