extends Node2D

func _ready() -> void:
	Musique.jouer("res://musique/cubedcanada+invaderloop.mp3")
	Global.etage = 5
	Global.sauvegarder_auto()
