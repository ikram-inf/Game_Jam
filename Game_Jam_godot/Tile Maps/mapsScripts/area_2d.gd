extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Musique.jouer("res://musique/high tech lab Mp.mp3")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(-1817.0, 1014.0))
