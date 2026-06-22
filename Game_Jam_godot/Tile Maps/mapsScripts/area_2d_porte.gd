extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.etage = 2
		Musique.jouer("res://musique/high tech lab Mp.mp3")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(-759.0, -360.0))
