extends Node2D

func _ready() -> void:
	Musique.jouer("res://musique/sci-fi_puzzle_in-game_3_bpm100.mp3")
	Global.etage = 0
	Global.sauvegarder_auto()
