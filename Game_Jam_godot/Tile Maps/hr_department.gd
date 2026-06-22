extends Node2D  # ou le type que tu utilises déjà

func _ready() -> void:
	Global.etage = 1
	Global.sauvegarder_auto()
	
