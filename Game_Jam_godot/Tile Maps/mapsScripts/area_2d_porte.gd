extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var main = get_tree().root.get_node("Main")
		main.teleporter(Vector2(-759.0, -325.0))
