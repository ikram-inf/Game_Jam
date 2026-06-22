extends Node2D

func _ready():
	match Global.etage:
		0:
			Musique.jouer("res://musique/sci-fi_puzzle_in-game_3_bpm100.mp3")
		1:
			Musique.jouer("res://musique/nebula.ogg")
		2:
			Musique.jouer("res://musique/high tech lab Mp.mp3")
		3:
			Musique.jouer("res://musique/alchemy_lab.mp3")
		4:
			Musique.jouer("res://musique/cubedcanada+invaderloop.mp3")
		5:
			Musique.jouer("res://musique/busy_but_calm_street_Mp.mp3")
		6:
			Musique.jouer("res://musique/entanglementmix.ogg")
		_:
			Musique.jouer("res://musique/Cave Paintings.mp3")

func teleporter(position_cible: Vector2) -> void:
	var fade = $ColorRect
	
	# Fade out
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 0.3)
	await tween.finished
	
	# Téléporter
	$CharacterBody2D.position = position_cible
	Global.sauvegarder_auto()
	
	# Fade in
	tween = create_tween()
	tween.tween_property(fade, "modulate:a", 0.0, 0.3)
