extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.etage = 7
		Musique.jouer("res://musique/entanglementmix.ogg")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(583, -2600))
