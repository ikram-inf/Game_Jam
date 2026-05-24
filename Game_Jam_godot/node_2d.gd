extends Node2D

func _ready() -> void:
	# On demande au DialogueManager d'ouvrir TA scène personnalisée
	# avec TON fichier d'histoire "intro.dialogue"
	DialogueManager.show_dialogue_balloon_scene(
		load("res://dialogue_balloon.tscn"),
		load("res://intro.dialogue"),
		"start"
	)
