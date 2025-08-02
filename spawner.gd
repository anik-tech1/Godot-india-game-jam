extends Node3D

@onready var enemy = preload("res://enemy.tscn")


func _on_timer_timeout() -> void:
	if Global.enemy_count <= 5 :
		var ene = enemy.instantiate()
		ene.position = position
		get_parent().get_node("enemyhandler").add_child(ene)
		Global.enemy_count = Global.enemy_count+1
	
	
