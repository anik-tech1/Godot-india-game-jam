extends Node3D
@onready var animation =$AnimationPlayer

func _process(delta):
		animation.play("new_animation")
