extends Button

func _on_pressed() -> void:
	var panel = get_parent().get_parent()
	for enfant in panel.get_children():
		if enfant is CanvasItem and enfant.visible and enfant.name != "HBoxContainer - BarreBoutons" and enfant.name != "LigneInférieure":
			enfant.visible = false

	var reussite = Global.sauvegarder_manuelle()
	if reussite:
		panel.get_node("SauvegarderEffectuée").visible = true
	else:
		panel.get_node("SauvegarderEchec").visible = true
