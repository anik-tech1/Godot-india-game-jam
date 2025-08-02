extends Node3D
func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	$Sketchfab_Scene/AnimationPlayer.play("walk")
	await get_tree().create_timer(3.0).timeout
	$ColorRect.visible = true
	await get_tree().create_timer(3.0).timeout
	get_tree().quit()
	
	
