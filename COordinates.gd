extends Label

@onready var ship = $"../../SpaceShip"
func _physics_process(_delta: float) -> void:
	
	if self.get_parent().get_parent().test_text == 1:
		self.text = (str(Score.asteroid1_num))
	elif self.get_parent().get_parent().test_text == 0:
		self.text = (str(ship.position))
