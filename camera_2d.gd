extends Camera2D

var max_shake:float = 100.0

var max_fade:float = 10.0

var shake_str:float = 0.0 


func apply_shake(m_s,f_s):
	max_fade = f_s
	max_shake = m_s
	shake_str = max_shake
	
	
	
func _process(delta: float) -> void:
	if shake_str>0:
		shake_str = lerp(shake_str, 0.0,max_fade*delta)
		offset = Vector2(randf_range(shake_str,-shake_str),randf_range(shake_str,-shake_str))
