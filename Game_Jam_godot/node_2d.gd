extends Node2D


func _ready() -> void:
	DialogueManager.show_dialogue_balloon_scene(
	load("res://dialogue_balloon.tscn"),
	load("res://intro.dialogue"),
    "start"
)
