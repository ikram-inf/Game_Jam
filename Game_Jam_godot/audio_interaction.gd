extends AudioStreamPlayer

func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interagir"):
		if not playing:
			play()
			await get_tree().create_timer(2.0).timeout
			stop()
