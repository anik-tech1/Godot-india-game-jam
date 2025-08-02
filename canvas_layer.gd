extends CanvasLayer

func _ready():
	Global.skip_function = true
	if Global.collectible == 3 :
		$Button4.visible = true



func _on_button_pressed() -> void:
	Global.skip_function = false
	get_tree().change_scene_to_file("res://startroom.tscn")


func _on_button_2_pressed() -> void:
	get_tree().quit()


func _on_button_4_pressed() -> void:
	pass # Replace with function body.
