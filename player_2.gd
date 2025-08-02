extends CharacterBody3D
@onready var foot: AudioStreamPlayer = $foot
var footstep = 0



const SPEED = 5.0
const MOUSE_SENS = 0.5

var can_shoot = true
var dead = false

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	$CanvasLayer/DeathScreen/Panel/Button.button_up.connect(restart)

func _input(event):
	if dead:
		return
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * MOUSE_SENS

func _process(delta):
	if Input.is_action_just_pressed("restart"):
		restart()
	if Input.is_action_just_pressed("move_forwards"):
		footstep = 1
	if Input.is_action_just_released("move_forwards"):
		footstep = 0
	if Input.is_action_just_pressed("move_backwards"):
		footstep = 1
	if Input.is_action_just_released("move_backwards"):
		footstep = 0
	if Input.is_action_just_pressed("move_left"):
		footstep = 1
	if Input.is_action_just_released("move_left"):
		footstep = 0
	if Input.is_action_just_pressed("move_right"):
		footstep = 1
	if Input.is_action_just_released("move_right"):
		footstep = 0
	if footstep == 1:
		foot.play()
	if footstep == 0:
		foot.stop()
	if dead:
		return

func _physics_process(delta):
	if dead:
		return
	var input_dir = Input.get_vector("move_left", "move_right", "move_forwards", "move_backwards")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()



func restart():
	get_tree().reload_current_scene()



func shoot_anim_done():
	can_shoot = true

func kill():
	dead = true
	$CanvasLayer/DeathScreen.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
