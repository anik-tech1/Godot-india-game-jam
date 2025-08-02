extends Node3D
@onready var train1: Node3D = $blockbench_export2
@onready var train2: Node3D = $blockbench_export
@onready var animation_player: AnimationPlayer = $blockbench_export/AnimationPlayer
@onready var label: Label = $Node/CanvasLayer/Label
@onready var timer: Timer = $Node/Timer
@onready var timer_2: Timer = $Node/Timer2

var time_left = 120  # 5 minutes

func _ready() -> void:
	animation_player.play("go")
	timer.start()
	timer_2.start()
	update_time_label()
	$blockbench_export3/Area3D2.process_mode = Node.PROCESS_MODE_DISABLED

	
	
func _on_timer_2_timeout() -> void:
		time_left -= 1
		update_time_label()
		if time_left <= 0:
			
			$spawner.queue_free()
			$blockbench_export/AudioStreamPlayer3D.stop()
			$blockbench_export2/AudioStreamPlayer3D.stop()
			$blockbench_export/AnimationPlayer.stop()
			$blockbench_export3/AnimationPlayerbluetrain.play("blue trainishere")
			$blockbench_export3/AudioStreamPlayer3D.play()
			timer_2.stop()


func update_time_label():
	var minutes = time_left / 60
	var seconds = time_left % 60
	$Node/CanvasLayer/Label.text = "%02d:%02d" % [minutes, seconds]



	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	animation_player.play("go")



	
