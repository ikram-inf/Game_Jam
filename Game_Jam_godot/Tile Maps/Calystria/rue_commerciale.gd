extends Node2D

func _ready() -> void:
	Musique.jouer("res://musique/busy_but_calm_street_Mp.mp3")
	Global.etage = 6
	Global.sauvegarder_auto()
