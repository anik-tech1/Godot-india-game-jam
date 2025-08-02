extends Area3D

func _on_area_entered(area: Area3D) -> void:
	if area.name ==("play"):
		Global.number = Global.number + 1
		print(Global.number)
		$AudioStreamPlayer.play()
		await get_tree().create_timer(1.0).timeout
		self.queue_free()
		
