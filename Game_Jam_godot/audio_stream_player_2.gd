extends AudioStreamPlayer

func _ready():
	bus = "SFX"

func _input(event):
	if Input.is_action_just_pressed("Interagir"):
		if not playing:
			play()
			await get_tree().create_timer(3.0).timeout
			stop()
			get_viewport().set_input_as_handled()
