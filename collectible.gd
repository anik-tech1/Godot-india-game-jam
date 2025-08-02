extends Area3D






func _on_area_entered(area: Area3D) -> void:
	if area.name == ("play"):
		Global.collectible = 0 + 1
		queue_free()
