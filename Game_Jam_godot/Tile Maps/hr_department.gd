extends Node2D
func _ready() -> void:
	Global.etage = 1
	Global.sauvegarder_auto()
	Musique.jouer("res://musique/nebula.ogg")
