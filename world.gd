extends Node2D

@export var testing_mode:bool
@export var asteroid_num:int 
@export var world_size:float 
@export var spawn_range:Vector2
@export_enum("position","aster_num") var test_text
var score:int = 0 
var spawn_x: float
var spawn_y: float
var player:CharacterBody2D
var py:float = 0.0
var px:float = 0.0
@export var max_aster1:int
var can_spawn_aster1:bool = true
const asteroid_type_1 = preload("res://asteroid_1.tscn")


func _ready() -> void:
	player = %SpaceShip
	if testing_mode:
		player.health = 999999999
		if test_text == 1:
			$CanvasLayer/Test_text.position = Vector2(360.0,331.0)
			$CanvasLayer/Test_text.show()
		if test_text == 0:
			$CanvasLayer/Test_text.position = Vector2(0.0,556.0)
			$CanvasLayer/Test_text.show()
	else:
		$CanvasLayer/Test_text.hide()
	
	player.get_node("Camera2D").zoom.x = world_size
	player.get_node("Camera2D").zoom.y = world_size
	for i in range(asteroid_num):
		
		spawn(asteroid_type_1)
	
func spawn(object):
	var o_c = object.instantiate()
	add_child(o_c)
	Score.asteroid1_num += 1
	
	o_c.dir = Vector2(randi_range(10,100),randi_range(10,100))
	get_random_spawn_pos()
	o_c.global_position = Vector2(spawn_x,spawn_y)
	
	if testing_mode:
		o_c.speed = 0
		
		o_c.health = 99999
		
func _process(_delta: float) -> void:
	#if %SpaceShip !=null:
	player = %SpaceShip
	py=player.global_position.y
	px = player.global_position.x
	if Score.asteroid1_num>max_aster1:
		can_spawn_aster1 = false
	elif Score.asteroid1_num<=max_aster1:
		can_spawn_aster1 = true
	score = Score.score
	$CanvasLayer/Score.text = " "+str(score)
	
func get_random_spawn_pos():
	spawn_x = randf_range(px-spawn_range.x,px+spawn_range.x)
	spawn_y = randf_range(py-spawn_range.y,py+spawn_range.y)
	


func _on_asteroid_spawn_time_timeout() -> void:
	var spawning_amount = randi_range(0,3)
	for i in range(spawning_amount):
		if Score.asteroid1_num<max_aster1:
			spawn(asteroid_type_1)
			
		if i == spawning_amount:
			get_node("Asteroid_spawn_time").start()
