extends Node3D
var label_no= 1
@onready var label: Label = $CanvasLayer2/Label

func _ready() -> void:
	Global.skip_function = true
	$Player/CameraPivot/SmoothCamera.make_current()
	await get_tree().create_timer(5.0).timeout

	$blockbench_export/AnimationPlayer.play("train go")
	$"blockbench_export/Train-1-99265".play()
func _process(delta: float) -> void:
	if Global.bomb == true:
	
		if Input.is_action_just_pressed("shoot"):
			label_no = label_no + 1
		if label_no == 2:
			label.text = "B2: Well , The signal isnt showing the bomb now , IT CHANGED to His WareHOUSE"
		if label_no == 3:
			label.text = "Thalor: What"
		if label_no == 4 :
			label.text = "B2 That motherfucker put a fake signal in the train"
		if label_no == 5 :
			label.text = "Thalor: we Fucked UP then"
		if label_no == 6 :
			$Sketchfab_Scene/Camera3D.make_current()
			await get_tree().create_timer(1.0).timeout

			$"CanvasLayer2/BeepHourlyBips3(id1629)Bsb".play()
			
			await get_tree().create_timer(5.0).timeout
			get_tree().change_scene_to_file("res://vindiesel.tscn")
			
