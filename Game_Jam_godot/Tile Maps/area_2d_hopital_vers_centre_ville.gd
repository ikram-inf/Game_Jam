extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.etage = 5
		Musique.jouer("res://musique/busy_but_calm_street_Mp.mp3")
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(-5874, -2228))
