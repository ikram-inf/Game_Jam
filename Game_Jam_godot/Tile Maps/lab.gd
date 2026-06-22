extends Node2D

func _ready() -> void:
	Global.etage = 2
	Global.sauvegarder_auto()
	
	Musique.jouer("res://musique/high tech lab Mp.mp3")
