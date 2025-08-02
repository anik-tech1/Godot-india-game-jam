extends Node
var enemy_count = 0
var enemy2_count = 0
var bomb = false

var skip_function = false
var collectible = 0
var number = 0
func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS





func _process(delta: float) -> void:
	if skip_function:
		return
	if Input.is_action_just_pressed("exit"):
		get_tree().paused = !get_tree().paused
		print("Paused state: ", get_tree().paused)
	if get_tree().paused == true :
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if get_tree().paused == false :
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
