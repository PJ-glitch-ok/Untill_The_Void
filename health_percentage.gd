extends Label

var can_indicate:bool = true
var can_not_indicate:bool = false

func _ready() -> void:
	self.hide()
	$indication_flash.wait_time = 0.3

func _process(_delta: float) -> void:
	if $"../TextureProgressBar2".value <= 40:
		
		if can_indicate:
			
			$indication_flash.start()
			self.show()
			can_not_indicate = true
			can_indicate = false
			
			
	


func _on_indication_flash_timeout() -> void:
	if can_not_indicate:
		self.hide()
		$indication_flash.start()
		can_not_indicate = false
	else:
		can_indicate = true
