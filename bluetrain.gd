extends Node3D


func _on_animation_playerbluetrain_animation_finished(anim_name: StringName) -> void:
	$Area3D2.process_mode = Node.PROCESS_MODE_INHERIT  # or ANY other mode
