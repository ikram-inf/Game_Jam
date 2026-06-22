extends Node2D
const TUTORIEL = preload("res://ui-ux/TutorielOverlay.tscn")

func _ready() -> void:
	await get_tree().create_timer(11.0).timeout
	
	if not Global.a_progression("intro_terminee"):
		Global.dialogue_en_cours = true
		DialogueManager.show_dialogue_balloon_scene(
			load("res://dialogue_balloon.tscn"),
			load("res://intro.dialogue"),
			"start"
		)
		DialogueManager.dialogue_ended.connect(_on_dialogue_termine)
	elif not Global.a_progression("tutoriel_vu"):
		_afficher_tutoriel()

func _on_dialogue_termine(_resource) -> void:
	DialogueManager.dialogue_ended.disconnect(_on_dialogue_termine)
	Global.dialogue_en_cours = false
	if not Global.a_progression("tutoriel_vu"):
		_afficher_tutoriel()

func _afficher_tutoriel() -> void:
	Global.dialogue_en_cours = true
	var tutoriel = TUTORIEL.instantiate()
	add_child(tutoriel)
	tutoriel.on_ferme.connect(_on_tutoriel_ferme)

func _on_tutoriel_ferme() -> void:
	Global.dialogue_en_cours = false
