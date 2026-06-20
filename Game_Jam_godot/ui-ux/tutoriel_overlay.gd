extends CanvasLayer
signal on_ferme

func _on_bouton_fermer_pressed() -> void:
	Global.marquer_progression("tutoriel_vu")
	on_ferme.emit()
	queue_free()
