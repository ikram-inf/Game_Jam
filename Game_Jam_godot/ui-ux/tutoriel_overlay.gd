extends CanvasLayer # ou le type que tu utilises
signal on_ferme

func _on_bouton_fermer_pressed() -> void:
	Global.marquer_progression("tutoriel_vu")
	Global.tutoriel_ferme.emit() # Envoie le signal au Global
	queue_free() # Ferme le tuto
