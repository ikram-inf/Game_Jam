extends Node

var musique: AudioStreamPlayer
var volume_sauvegarde: float = 0.0

func _ready():
	if AudioServer.get_bus_index("Musique") == -1:
		AudioServer.add_bus(-1)
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "Musique")
	
	musique = AudioStreamPlayer.new()
	musique.bus = "Musique"
	add_child(musique)
	musique.finished.connect(_on_musique_finie)

func _on_musique_finie() -> void:
	musique.play()

func jouer(chemin: String) -> void:
	if musique.stream != load(chemin):
		if musique.playing:
			var t = create_tween()
			t.tween_property(musique, "volume_db", -80.0, 1.0)
			await t.finished
		musique.stream = load(chemin)
		musique.volume_db = -80.0
		musique.play()
		var t2 = create_tween()
		t2.tween_property(musique, "volume_db", volume_sauvegarde, 1.0)

func set_volume(valeur: float) -> void:
	volume_sauvegarde = linear_to_db(valeur)
	musique.volume_db = volume_sauvegarde

func pause() -> void:
	musique.stream_paused = true

func reprendre() -> void:
	musique.stream_paused = false
