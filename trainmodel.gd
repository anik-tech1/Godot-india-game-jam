extends Node3D


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	#
	$"../blockbench_export2/AudioStreamPlayer3D".play()
