extends Area3D



func _on_body_entered(body: Node3D) -> void:
	if body.name == ("Player"):
		$"../blockbench_export/Camera3D".make_current()
		$"../Label".text = ""
		$"../CanvasLayer2".visible = true
		Global.bomb = true
