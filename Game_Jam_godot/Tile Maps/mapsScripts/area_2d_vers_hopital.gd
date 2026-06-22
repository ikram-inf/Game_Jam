extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.etage = 4
		Musique.jouer("res://musique/cubedcanada+invaderloop.mp3")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(3428, -457))
