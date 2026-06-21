extends Node2D

func _ready() -> void:
	AudioManager.jouer_musique(preload("res://musique/pour_jouer.mp3"))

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
