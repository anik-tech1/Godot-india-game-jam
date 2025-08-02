extends Node3D

@onready var enemy = preload("res://enemy2.tscn")


func _on_timer_timeout() -> void:
	if Global.enemy_count <= 5 :
		var ene = enemy.instantiate()
		ene.position = position
		get_parent().get_node("enemyhandler2").add_child(ene)
		Global.enemy2_count = Global.enemy2_count+1
	
	
