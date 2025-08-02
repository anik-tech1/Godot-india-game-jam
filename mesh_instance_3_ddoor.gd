extends MeshInstance3D
func _ready() -> void:
	print(Global.number)
	

func _process(delta: float) -> void:
	if Global.number == 5:
		$".".queue_free()
		
