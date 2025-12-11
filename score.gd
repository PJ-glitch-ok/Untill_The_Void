extends Node


var score:int = 0
var asteroid1_num:int = 0
var isded:bool = false
var is_reset_called = false


func reset(player):
	is_reset_called = true
	score = 0
	player.health = 100
	asteroid1_num = 0
	isded = false
	player.global_position = Vector2(497.0,253.0)
	for child in $".".get_children():
		if child.get_child(0).name == "Asteroid":
			child.take_damage(90000)
