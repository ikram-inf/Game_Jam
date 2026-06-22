extends Area2D

var peut_interagir = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		peut_interagir = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		peut_interagir = false

func _process(_delta: float) -> void:
	if peut_interagir and Input.is_action_just_pressed("Interagir") and not Global.dialogue_en_cours:
		Global.dialogue_en_cours = true
		DialogueManager.show_dialogue_balloon_scene(
			load("res://dialogue_balloon.tscn"),
			load("res://intro.dialogue"),
			"ascenseur"
		)
		if not DialogueManager.dialogue_ended.is_connected(_on_dialogue_termine):
			DialogueManager.dialogue_ended.connect(_on_dialogue_termine)

func _on_dialogue_termine(_resource) -> void:
	DialogueManager.dialogue_ended.disconnect(_on_dialogue_termine)
	Global.dialogue_en_cours = false
	var main = get_tree().root.get_node("Main")
	match Global.etage:
		1:
			Musique.jouer("res://musique/nebula.ogg")
			main.teleporter(Vector2(-2930.0, 3320.0))
		0:
			Musique.jouer("res://musique/sci-fi_puzzle_in-game_3_bpm100.mp3")
			main.teleporter(Vector2(-2026.0, 5900.0))
