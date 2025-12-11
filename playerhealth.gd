extends Control

func _physics_process(_delta: float) -> void:
	if get_parent().get_parent().get_node("SpaceShip").is_inside_tree():
		#self.get_node("Score2").text = str(self.get_node("TextureProgressBar2").value)+"%"
		self.get_node("TextureProgressBar2").value = get_parent().get_parent().get_node("SpaceShip").health
		
