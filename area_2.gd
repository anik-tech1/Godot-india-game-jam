extends Area3D


func _on_area_entered(area: Area3D) -> void:
	if area.name == ("play"):
		preload("res://scene_3_last.tscn")
