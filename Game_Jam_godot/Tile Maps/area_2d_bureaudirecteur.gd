extends Area2D

@export var dialogue_file: String = "res://intro.dialogue"
@export var dialogue_key: String = "RecompensesCezanne"
var peut_interagir = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		peut_interagir = true
		print("Vous pouvez interagir (appuyez sur E)")

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		peut_interagir = false 

func _process(_delta: float) -> void:
	if peut_interagir and Input.is_action_just_pressed("Interagir") and not Global.dialogue_en_cours:
		Global.dialogue_en_cours = true
		DialogueManager.show_dialogue_balloon_scene(
			load("res://dialogue_balloon.tscn"),
			load(dialogue_file),
			dialogue_key
		)
		if not DialogueManager.dialogue_ended.is_connected(_on_dialogue_termine):
			DialogueManager.dialogue_ended.connect(_on_dialogue_termine)

func _on_dialogue_termine(_resource) -> void:
	DialogueManager.dialogue_ended.disconnect(_on_dialogue_termine)
	Global.dialogue_en_cours = false
