extends Control
signal on_ferme
@onready var liste_container: VBoxContainer = $PanelChargerPartie/ScrollContainer/ListeSauvegardes
const CARTE_SAUVEGARDE = preload("res://ui-ux/CarteSauvegarde.tscn")

func _ready() -> void:
	actualiser_liste()
	var scrollbar = $PanelChargerPartie/ScrollContainer.get_v_scroll_bar()

	var style_grabber = StyleBoxFlat.new()
	style_grabber.bg_color = Color(0.2, 0.8, 0.8)
	style_grabber.corner_radius_top_left = 6
	style_grabber.corner_radius_top_right = 6
	style_grabber.corner_radius_bottom_left = 6
	style_grabber.corner_radius_bottom_right = 6
	scrollbar.add_theme_stylebox_override("grabber", style_grabber)

	var style_grabber_hover = StyleBoxFlat.new()
	style_grabber_hover.bg_color = Color(0.3, 0.9, 0.9)
	style_grabber_hover.corner_radius_top_left = 6
	style_grabber_hover.corner_radius_top_right = 6
	style_grabber_hover.corner_radius_bottom_left = 6
	style_grabber_hover.corner_radius_bottom_right = 6
	scrollbar.add_theme_stylebox_override("grabber_highlight", style_grabber_hover)

	var style_grabber_pressed = StyleBoxFlat.new()
	style_grabber_pressed.bg_color = Color(0.1, 0.6, 0.6)
	style_grabber_pressed.corner_radius_top_left = 6
	style_grabber_pressed.corner_radius_top_right = 6
	style_grabber_pressed.corner_radius_bottom_left = 6
	style_grabber_pressed.corner_radius_bottom_right = 6
	scrollbar.add_theme_stylebox_override("grabber_pressed", style_grabber_pressed)

func actualiser_liste() -> void:
	for enfant in liste_container.get_children():
		enfant.queue_free()

	var espaceur_haut = Control.new()
	espaceur_haut.custom_minimum_size = Vector2(0, 2)
	liste_container.add_child(espaceur_haut)

	var sauvegardes = Global.lister_toutes_les_sauvegardes()
	if sauvegardes.is_empty():
		var label_vide = Label.new()
		label_vide.text = "Aucune sauvegarde disponible."
		label_vide.add_theme_font_override("font", load("res://fonts/dogica/dogicapixel.ttf"))
		label_vide.add_theme_font_size_override("font_size", 12)
		liste_container.add_child(label_vide)
		return
	sauvegardes.sort_custom(func(a, b): return a.date > b.date)
	for sauvegarde in sauvegardes:
		var carte = CARTE_SAUVEGARDE.instantiate()
		liste_container.add_child(carte)
		var nom_affiche = "Autosave" if sauvegarde.nom_slot == "autosave" else "Fichier %d" % (int(sauvegarde.nom_slot.trim_prefix("slot_")) + 1)
		var minutes = int(sauvegarde.get("temps_jeu_secondes", 0.0) / 60)
		var duree_affichee = "%dh %02dmin" % [minutes / 60, minutes % 60]
		carte.remplir({
			"nom_affiche": nom_affiche,
			"date_affichee": sauvegarde.get("date_affichee", sauvegarde.date),
			"duree_affichee": duree_affichee
		})
		carte.pressed.connect(_on_sauvegarde_choisie.bind(sauvegarde.nom_slot))

	var espaceur_bas = Control.new()
	espaceur_bas.custom_minimum_size = Vector2(0, 2)
	liste_container.add_child(espaceur_bas)
func _on_sauvegarde_choisie(nom_slot: String) -> void:
	Global.charger(nom_slot)
	get_tree().change_scene_to_file("res://main.tscn")

func _on_bouton_retour_pressed() -> void:
	on_ferme.emit()
	queue_free()
