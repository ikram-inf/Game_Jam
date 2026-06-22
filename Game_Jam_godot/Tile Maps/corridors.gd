extends Node2D

func _ready() -> void:
	$"../Musique".stop() 
	$"../Musique".stream = load("res://musique/corridors.mp3")
	$"../Musique".play()
	Global.etage = 2
	Global.sauvegarder_auto()
