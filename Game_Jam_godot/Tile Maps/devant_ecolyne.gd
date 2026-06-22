extends Node2D

func _ready() -> void:
	Musique.jouer("res://musique/entanglementmix.ogg")
	Global.etage = 7
	Global.sauvegarder_auto()
