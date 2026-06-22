extends Node
signal demande_fermeture

@onready var panel = $Panel
@onready var barre_boutons = get_node("Panel/HBoxContainer - BarreBoutons")
var instance_parametres = null

func _on_bouton_quitter_pressed() -> void:
	demande_fermeture.emit()

func _on_bouton_profil_pressed() -> void:
	_cacher_tous_les_panels()
	panel.get_node("Profil").visible = true

func _on_bouton_quete_pressed() -> void:
	_cacher_tous_les_panels()
	panel.get_node("Quête").visible = true

func _on_bouton_sauvegarder_pressed() -> void:
	_cacher_tous_les_panels()
	var reussite = Global.sauvegarder_manuelle()
	if reussite:
		panel.get_node("SauvegarderEffectuée").visible = true
	else:
		panel.get_node("SauvegarderEchec").visible = true

func _cacher_tous_les_panels() -> void:
	for enfant in panel.get_children():
		if enfant is CanvasItem and enfant.visible and enfant.name != "HBoxContainer - BarreBoutons" and enfant.name != "LigneInférieure":
			enfant.visible = false

func _on_bouton_parametres_pressed() -> void:
	if instance_parametres != null:
		return
	_cacher_tous_les_panels()
	barre_boutons.visible = false
	panel.visible = false
	instance_parametres = preload("res://ui-ux/parametres.tscn").instantiate()
	instance_parametres.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(instance_parametres)
	instance_parametres.on_ferme.connect(_on_parametres_ferme)
	

func _on_parametres_ferme() -> void:
	if is_instance_valid(instance_parametres):
		instance_parametres.queue_free()
	instance_parametres = null
	panel.visible = true
	barre_boutons.visible = true
	_cacher_tous_les_panels()
	panel.get_node("Profil").visible = true

func _on_bouton_sauvegarde_effectuée_pressed() -> void:
	panel.get_node("SauvegarderEffectuée").visible = false
	panel.get_node("Profil").visible = true

func _on_bouton_sauvegarde_echec_pressed() -> void:
	panel.get_node("SauvegarderEchec").visible = false
	panel.get_node("Profil").visible = true
	
func _ready() -> void:
	Global.quete_changee.connect(_actualiser_quete)
	_actualiser_quete()

func _actualiser_quete() -> void:
	var panneau_quete = panel.get_node("Quête")
	panneau_quete.get_node("QueteTitre").text = Global.quete_titre
	panneau_quete.get_node("EtatQuete").text = Global.quete_sous_titre
	panneau_quete.get_node("Description").text = Global.quete_description
	panneau_quete.get_node("Objectif").text = Global.quete_objectif
