extends Sprite2D

var t = 1
@export_range(0,90,0.00000001) var fade_speed:float

func _physics_process(_delta: float) -> void:
	var dir:Vector2 = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
	
	if self.get_parent().get_class() != "Window" and get_parent().get_class() != "Sprite2D" :
		global_rotation = get_parent().get_node("SpaceShip").global_rotation
		position += 1*(-dir)
	
		 
		dir = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
		#self.modulate.a -= fade_speed
		t -= fade_speed
		
		#self.modulate = modulate.darkened(0.1)
		if self.modulate.a <= 0 or t <= 0 :
			
			queue_free()
		
