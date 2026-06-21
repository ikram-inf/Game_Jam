extends Node

var musique: AudioStreamPlayer

func _ready():
	# Créer le bus
	if AudioServer.get_bus_index("Musique") == -1:
		AudioServer.add_bus(-1)
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "Musique")
	
	# Créer le lecteur audio
	musique = AudioStreamPlayer.new()
	musique.bus = "Musique"
	add_child(musique)

func jouer(chemin: String) -> void:
	if musique.stream != load(chemin):
		musique.stream = load(chemin)
		musique.play()

func pause() -> void:
	musique.stream_paused = true

func reprendre() -> void:
	musique.stream_paused = false
