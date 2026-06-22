extends Node
signal quete_changee
signal tutoriel_ferme # <-- AJOUTE CETTE LIGNE


var vitesse_texte: float = 0.02
var spawn_position: Vector2 = Vector2.ZERO
var etage: int = -1
var dialogue_en_cours = false
var temps_jeu_secondes: float = 0.0
var progression: Dictionary = {}
var quete_titre: String = ""
var quete_sous_titre: String = ""
var quete_description: String = ""
var quete_objectif: String = ""

const NB_SLOTS_MAX = 10
const SLOT_AUTOSAVE = "autosave"
const DOSSIER_SAVES = "user://saves/"

func definir_quete(titre: String, sous_titre: String, description: String, objectif: String) -> void:
	quete_titre = titre
	quete_sous_titre = sous_titre
	quete_description = description
	quete_objectif = objectif
	quete_changee.emit()

func _ready() -> void:
	# Crée le dossier de sauvegardes s'il n'existe pas
	DirAccess.make_dir_recursive_absolute(DOSSIER_SAVES)
	
func marquer_progression(cle: String) -> void:
	progression[cle] = true

func a_progression(cle: String) -> bool:
	return progression.get(cle, false)
	
func _formater_date_affichage() -> String:
	var d = Time.get_datetime_dict_from_system()
	return "%02d/%02d %02d:%02d" % [d.day, d.month, d.hour, d.minute]

func _process(delta: float) -> void:
	temps_jeu_secondes += delta

## Construit le dictionnaire représentant l'état actuel du jeu
func construire_etat_jeu() -> Dictionary:
	var joueur = get_tree().get_first_node_in_group("player")
	var position_joueur = joueur.position if joueur else Vector2.ZERO

	return {
		"position_x": position_joueur.x,
		"position_y": position_joueur.y,
		"date": Time.get_datetime_string_from_system(),
		"date_affichee": _formater_date_affichage(),	
		"temps_jeu_secondes": temps_jeu_secondes,
		"progression": progression,
	}


## Sauvegarde dans un slot précis (nom de fichier, ex: "autosave", "slot_0", "slot_1"...)
func sauvegarder(nom_slot: String) -> bool:
	var etat = construire_etat_jeu()
	var fichier = FileAccess.open(DOSSIER_SAVES + nom_slot + ".json", FileAccess.WRITE)
	if fichier == null:
		push_error("Impossible de créer la sauvegarde : " + nom_slot)
		return false
	fichier.store_string(JSON.stringify(etat))
	fichier.close()
	return true


## Sauvegarde rapide (auto-save), écrase toujours le même fichier
func sauvegarder_auto() -> bool:
	return sauvegarder(SLOT_AUTOSAVE)


## Sauvegarde manuelle : prend un slot vide, sinon le plus ancien slot existant
func sauvegarder_manuelle() -> bool:
	var slots = lister_slots_manuels()
	var nom_slot = ""

	if slots.size() < NB_SLOTS_MAX:
		# Cherche le premier numéro de slot libre
		for i in range(NB_SLOTS_MAX):
			var candidat = "slot_%d" % i
			if not FileAccess.file_exists(DOSSIER_SAVES + candidat + ".json"):
				nom_slot = candidat
				break
	else:
		# Tous les slots sont pris : on écrase le plus ancien
		var plus_ancien = slots[0]
		for s in slots:
			if s.date < plus_ancien.date:
				plus_ancien = s
		nom_slot = plus_ancien.nom_slot

	return sauvegarder(nom_slot)


## Charge une sauvegarde depuis un nom de slot et applique l'état au jeu
func charger(nom_slot: String) -> bool:
	var chemin = DOSSIER_SAVES + nom_slot + ".json"
	if not FileAccess.file_exists(chemin):
		push_error("Sauvegarde introuvable : " + nom_slot)
		return false

	var fichier = FileAccess.open(chemin, FileAccess.READ)
	var contenu = fichier.get_as_text()
	fichier.close()

	var resultat = JSON.parse_string(contenu)
	if resultat == null:
		push_error("Sauvegarde corrompue : " + nom_slot)
		return false

	spawn_position = Vector2(resultat.get("position_x", 0.0), resultat.get("position_y", 0.0))
	temps_jeu_secondes = resultat.get("temps_jeu_secondes", 0.0)
	progression = resultat.get("progression", {})

	var joueur = get_tree().get_first_node_in_group("player")
	if joueur:
		joueur.position = spawn_position
		spawn_position = Vector2.ZERO

	return true


## Charge automatiquement la sauvegarde la plus récente (auto-save ou manuelle), si elle existe
func charger_derniere_sauvegarde() -> bool:
	var toutes = lister_toutes_les_sauvegardes()
	if toutes.is_empty():
		return false

	var plus_recente = toutes[0]
	for s in toutes:
		if s.date > plus_recente.date:
			plus_recente = s

	return charger(plus_recente.nom_slot)


## Retourne la liste des slots manuels uniquement (pas l'autosave), avec leurs infos
func lister_slots_manuels() -> Array:
	return _lister_dossier_saves(false)


## Retourne TOUTES les sauvegardes (autosave incluse)
func lister_toutes_les_sauvegardes() -> Array:
	return _lister_dossier_saves(true)


func _lister_dossier_saves(inclure_autosave: bool) -> Array:
	var resultats = []
	var dir = DirAccess.open(DOSSIER_SAVES)
	if dir == null:
		return resultats

	dir.list_dir_begin()
	var nom_fichier = dir.get_next()
	while nom_fichier != "":
		if nom_fichier.ends_with(".json"):
			var nom_slot = nom_fichier.trim_suffix(".json")
			if nom_slot == SLOT_AUTOSAVE and not inclure_autosave:
				nom_fichier = dir.get_next()
				continue

			var fichier = FileAccess.open(DOSSIER_SAVES + nom_fichier, FileAccess.READ)
			var contenu = fichier.get_as_text()
			fichier.close()
			var data = JSON.parse_string(contenu)
			if data != null:
				resultats.append({
					"nom_slot": nom_slot,
					"date": data.get("date", ""),
					"date_affichee": data.get("date_affichee", ""),
					"temps_jeu_secondes": data.get("temps_jeu_secondes", 0.0)
				})
		nom_fichier = dir.get_next()
	dir.list_dir_end()

	return resultats
