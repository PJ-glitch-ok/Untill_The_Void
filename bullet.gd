extends CharacterBody2D

const burst = preload("res://burst_effect.tscn")

var speed:int = 0
@onready var despawn_timer:Timer  = $Despawntimer
var despawn_time:float = 0.0

func _ready() -> void:
	
	despawn_timer.wait_time = despawn_time
	despawn_timer.start()
	
	

func _physics_process(_delta: float) -> void:
	#if get_parent().is_class("Node2D"):
	var dir:Vector2 = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
		
	velocity = dir*speed
	
	move_and_slide()


func _on_despawntimer_timeout() -> void:
	queue_free() # Replace with function body.


func shot(_from):
	var new_e = burst.instantiate()
	get_parent().add_child(new_e)
	self.get_node("RemoteTransform2D").remote_path = new_e.get_path()
	#new_e.burst(global_position,5.25,6)
	new_e.burst(-0.25,8,8)
	queue_free()
