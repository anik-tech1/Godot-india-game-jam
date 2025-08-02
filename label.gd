extends Label
var label_no = 1

func _ready() -> void:
	$".".text = "Thalor: He’s still out there.I know he is. That bomb—it’s not just some myth. It could erase everything."
	$".".autowrap_mode = TextServer.AUTOWRAP_WORD  # Breaks at word boundaries
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		label_no = label_no + 1
	if label_no == 2:
		$".".text = "B2(on earpiece): It’s been twenty years. If he had the power to collapse spacetime, we wouldn’t still be breathing."
	if label_no == 3:
		$".".text = "Thalor: He called it a “Singularity Seed.”One spark, and every atom remembers nothing."
	if label_no == 4 :
		$".".text = "Thalor: He said he'd wait.“The universe forgets... but I remember.” What if today’s the day?"
	if label_no == 5 :
		$".".text = "B2: Then let him come. We didn’t survive the Rift just to fear shadows."
	if label_no == 6 :
		$".".text = "Thalor: We should’ve ended him when we had the chance.He was building something that shouldn’t exist."
	if label_no == 7:
		$".".text == "B2: And maybe it never did. Don’t give your life to a ghost. We fight the moment, not the maybe."
	if label_no == 8 :
		$".".text = "Thalor: If he presses that trigger—Everything ends."
	if label_no == 9:
		$".".text = "B2: pfft.  Dont worry"
	if label_no ==10:
		$".".text = "B2: wait ... Holy shit!! I found it. In the golden train… docked at the heart of the universe. It’s humming. Alive."
	if label_no == 11:
		$".".text = "Thalor: The Singularity Seed? He planted it there?"
	if label_no == 12:
		$".".text ="B2: He’s primed it.  The train’s circuits pulse like dying stars. One trigger and… reality folds."
	if label_no == 13:
		$".".text = "Thalor: Then it’s time. I handle him now."
	if label_no == 14:
		$".".text = "B2: it's at the heart of the Universe"
	if label_no==15 :
		$".".text = "Thalor: Perfect. I’ll tear every echo down, until only silence remains."
	if label_no == 16:
		$".".text = "B2: You might need to take the the train from train from cosmic station to go there."
	if label_no == 18 :
		$".".hide()
		$"../layer".hide()
		get_tree().change_scene_to_file("res://world.tscn")
		label_no = 1
	if label_no == 17 :
		$".".text = "B2: BUT !! Beware of the creatures that lurk there"
