extends Button

func _on_pressed() -> void:
	var panel = get_parent().get_parent()
	for enfant in panel.get_children():
		if enfant is CanvasItem and enfant.visible and enfant.name != "HBoxContainer - BarreBoutons" and enfant.name != "LigneInférieure":
			enfant.visible = false
	panel.get_node("Quête").visible = true
