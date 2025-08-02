extends ColorRect

func _on_button_3_pressed() -> void:
	self.visible = true  # or just: visible = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		self.visible = false  # or just: visible = false
