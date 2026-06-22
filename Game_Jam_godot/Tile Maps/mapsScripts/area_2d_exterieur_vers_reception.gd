extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Musique.jouer("res://musique/sci-fi_puzzle_in-game_3_bpm100.mp3")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(-1320.0, 6532.0))
