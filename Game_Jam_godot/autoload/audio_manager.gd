extends Node

var lecteur_musique: AudioStreamPlayer
var lecteur_sfx: AudioStreamPlayer
var musique_actuelle: AudioStream = null

func _ready() -> void:
	lecteur_musique = AudioStreamPlayer.new()
	lecteur_musique.bus = "Musique"
	add_child(lecteur_musique)

	lecteur_sfx = AudioStreamPlayer.new()
	lecteur_sfx.bus = "SFX"
	add_child(lecteur_sfx)

func jouer_musique(musique: AudioStream) -> void:
	if musique_actuelle == musique:
		return
	musique_actuelle = musique
	lecteur_musique.stream = musique
	lecteur_musique.play()

func jouer_son(son: AudioStream) -> void:
	lecteur_sfx.stream = son
	lecteur_sfx.play()

func definir_volume_musique(valeur_lineaire: float) -> void:
	var bus = AudioServer.get_bus_index("Musique")
	AudioServer.set_bus_volume_db(bus, linear_to_db(valeur_lineaire))

func definir_volume_sfx(valeur_lineaire: float) -> void:
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bus, linear_to_db(valeur_lineaire))
