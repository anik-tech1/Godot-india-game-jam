extends Node3D

@export var max_rotation_degrees := 270.0
@export var mouse_sensitivity := 0.2

var current_yaw := 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		current_yaw -= event.relative.x * mouse_sensitivity
		current_yaw = clamp(current_yaw, -max_rotation_degrees / 2, max_rotation_degrees / 2)
		rotation.y = deg_to_rad(current_yaw)
