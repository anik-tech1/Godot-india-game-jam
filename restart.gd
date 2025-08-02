extends CanvasLayer

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		$".".visible = true
		

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
