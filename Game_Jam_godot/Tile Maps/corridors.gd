extends Node2D
func _ready() -> void:
	Musique.jouer("res://musique/alchemy_lab.mp3")
	Global.etage = 3
	Global.sauvegarder_auto()
