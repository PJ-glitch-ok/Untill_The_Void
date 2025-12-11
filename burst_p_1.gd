extends Sprite2D
var v:Vector2 = Vector2.ZERO
var s:Vector2 = Vector2.ZERO

func bust(ss,sizex,sizey):
	var dir = Vector2.from_angle(deg_to_rad(-90)+self.rotation)
	v = dir*10
	global_scale = Vector2(sizex,sizey)
	s = Vector2(ss,ss)

func _physics_process(_delta: float) -> void:
	global_position += v
	global_scale += s
	if global_scale.x <= 0.1  or global_scale.y <= 0.1 :
		queue_free()
