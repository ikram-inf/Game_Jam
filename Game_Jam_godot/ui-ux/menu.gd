extends Node
signal demande_fermeture

@onready var panel = $Panel
@onready var barre_boutons = get_node("Panel/HBoxContainer - BarreBoutons")
var instance_parametres = null

var fragments_quete = ["Discussion", "Papiers1", "DiscussionLivre"]  # ← Ajouter ça

func _ready():
	DialogueManager.dialogue_ended.connect(_on_dialogue_termine)
	charger_quetes()  # ← Ajouter ça

func charger_quetes() -> void:
	var config = ConfigFile.new()
	if config.load("user://touches.cfg") != OK:
		return
	
	if config.has_section_key("quetes", "fragments_actives"):
		var fragments = config.get_value("quetes", "fragments_actives")
		Global.fragments_actives = fragments
		Global.quetes_completees = fragments.size()
		mettre_a_jour_quete()

func sauvegarder_quetes() -> void:
	var config = ConfigFile.new()
	config.load("user://touches.cfg")  # Charge le fichier existant
	config.set_value("quetes", "fragments_actives", Global.fragments_actives)
	config.save("user://touches.cfg")

func _on_dialogue_termine(resource) -> void:
	var fragment_name = resource.resource_name
	
	if fragment_name in fragments_quete and fragment_name not in Global.fragments_actives:
		Global.fragments_actives.append(fragment_name)
		Global.quetes_completees += 1
		mettre_a_jour_quete()
		sauvegarder_quetes()  # ← Sauvegarder après chaque quête

func mettre_a_jour_quete() -> void:
	if Global.quetes_completees == 0:
		return
	
	var label_quete = panel.get_node("Quête/Objectif")
	label_quete.text = "Fragments complétés: %d/3" % Global.quetes_completees
	
	if Global.quetes_completees >= 3:
		label_quete.text = "Quête terminée ! ✅"

func _on_bouton_quitter_pressed() -> void:
	AudioManager.jouer_son(preload("res://musique/click.wav"))
	demande_fermeture.emit()
	

func _on_bouton_profil_pressed() -> void:
	AudioManager.jouer_son(preload("res://musique/click.wav"))
	_cacher_tous_les_panels()
	panel.get_node("Profil").visible = true

func _on_bouton_quete_pressed() -> void:
	AudioManager.jouer_son(preload("res://musique/click.wav"))
	_cacher_tous_les_panels()
	panel.get_node("Quête").visible = true

func _on_bouton_sauvegarder_pressed() -> void:
	AudioManager.jouer_son(preload("res://musique/click.wav"))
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
	AudioManager.jouer_son(preload("res://musique/click.wav"))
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
	AudioManager.jouer_son(preload("res://musique/click.wav"))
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
