extends Node2D
# --- Réglages de la cinématique d'intro ---
@export var intro_camera_start: Vector2 = Vector2(1580, -1804)
@export var intro_camera_end: Vector2 = Vector2(1580, -2750)
@export var intro_camera_duration: float = 8.0
@export var intro_position_joueur: Vector2 = Vector2(-516, -500)
@export var intro_fade_duration: float = 3.0
@export var intro_fade_out_avance: float = 0.05  # combien de secondes avant la fin du pan le fade out doit être terminé
@onready var label_objectif: Label = $CanvasLayer/PanelContainer/MarginContainer/Objectif

func _ready():
	match Global.etage:
		0:
			Musique.jouer("res://musique/sci-fi_puzzle_in-game_3_bpm100.mp3")
		1:
			Musique.jouer("res://musique/nebula.ogg")
		2:
			Musique.jouer("res://musique/high tech lab Mp.mp3")
		3:
			Musique.jouer("res://musique/alchemy_lab.mp3")
		4:
			Musique.jouer("res://musique/cubedcanada+invaderloop.mp3")
		5:
			Musique.jouer("res://musique/busy_but_calm_street_Mp.mp3")
		6:
			Musique.jouer("res://musique/entanglementmix.ogg")
		_:
			Musique.jouer("res://musique/Cave Paintings.mp3")
# --- Réglages de l'entrée des visiteurs (Aziel + Supérieur) ---
const AZIEL_SCENE = preload("res://characters/Aziel.tscn")
const PDG_SCENE = preload("res://characters/PDG.tscn")

var instance_aziel: Node2D = null
var instance_pdg: Node2D = null

func _ready() -> void:
	play_intro_cinematic()
	AudioManager.jouer_musique(preload("res://musique/pour_jouer.mp3"))
	Global.quete_changee.connect(_actualiser_label_objectif)
	Global.tutoriel_ferme.connect(_on_tutoriel_ferme)
	_actualiser_label_objectif()
	$CanvasLayer/PanelContainer.visible = false
	
func _actualiser_label_objectif() -> void:
	label_objectif.text = Global.quete_objectif

func teleporter(position_cible: Vector2) -> void:
	var fade = $ColorRect
	
	# Fade out
	var tween = create_tween()
	tween.tween_property(fade, "modulate:a", 1.0, 0.3)
	await tween.finished
	
	# Téléporter
	$CharacterBody2D.position = position_cible
	Global.sauvegarder_auto()
	
	# Fade in
	tween = create_tween()
	tween.tween_property(fade, "modulate:a", 0.0, 0.3)

func play_intro_cinematic() -> void:
	var player = $CharacterBody2D
	var fade = $ColorRect
	# Désactiver les contrôles du joueur pendant la cinématique (il est hors champ)
	player.set_physics_process(false)
	player.set_process_input(false)
	# Créer une caméra temporaire dédiée à la cinématique
	var cinematic_camera = Camera2D.new()
	add_child(cinematic_camera)
	cinematic_camera.position = intro_camera_start
	cinematic_camera.zoom = Vector2(0.5, 0.5)
	cinematic_camera.make_current()
	# Écran noir au départ
	fade.modulate.a = 1.0
	# Pan de la caméra : bas → haut (démarre immédiatement)
	var tween = create_tween()
	tween.tween_property(cinematic_camera, "position", intro_camera_end, intro_camera_duration)
	# Fade in en parallèle, dès le début du mouvement
	var fade_in = create_tween()
	fade_in.tween_property(fade, "modulate:a", 0.0, intro_fade_duration)
	# On attend jusqu'au moment où le fade out doit démarrer
	# (pour qu'il se termine intro_fade_out_avance secondes avant la fin du pan)
	var temps_avant_fade_out = intro_camera_duration - intro_fade_duration - intro_fade_out_avance
	if temps_avant_fade_out > 0:
		await get_tree().create_timer(temps_avant_fade_out).timeout
	# Fade out, qui se termine avant la fin du pan
	var fade_out = create_tween()
	fade_out.tween_property(fade, "modulate:a", 1.0, intro_fade_duration)
	await fade_out.finished
	# On attend la fin réelle du pan de caméra (s'il reste du temps)
	await tween.finished
	# Nettoyage de la caméra temporaire
	cinematic_camera.queue_free()
	# Téléporter le joueur dans Lab et tout réactiver
	player.position = intro_position_joueur
	player.set_physics_process(true)
	player.set_process_input(true)
	var anim_player = player.get_node("AnimationPlayer")
	anim_player.play("walkForwardWithLabCoat")
	anim_player.seek(0.0, true)
	anim_player.pause()
	$CharacterBody2D/Camera2D.make_current()
	# Fade in final : on découvre le joueur dans Lab
	var fade_reveal = create_tween()
	fade_reveal.tween_property(fade, "modulate:a", 0.0, intro_fade_duration)

## Fait entrer les visiteurs (aller uniquement)
func faire_entrer_visiteurs() -> void:
	var camera_joueur = $CharacterBody2D/Camera2D
	camera_joueur.position_smoothing_enabled = false
	
	var pos_depart = camera_joueur.global_position
	var distance_slide = 240 
	var pos_destination = pos_depart - Vector2(distance_slide, 0)
	
	var tween = create_tween()
	tween.tween_property(camera_joueur, "global_position", pos_destination, 1.5).set_trans(Tween.TRANS_CUBIC)
	# On ne met pas de await ici, c'est voulu pour que la caméra glisse pendant que les persos arrivent

## Fait revenir la caméra (appelable quand tu veux)
func ramener_camera() -> void:
	var camera_joueur = $CharacterBody2D/Camera2D
	
	# Au lieu d'utiliser "position" (relatif), on utilise "global_position" (monde)
	# comme dans la fonction d'aller.
	var pos_actuelle = camera_joueur.global_position
	var pos_cible = pos_actuelle + Vector2(240, 0) # On ajoute 240 au lieu de soustraire
	
	var tween = create_tween()
	tween.tween_property(camera_joueur, "global_position", pos_cible, 1.0).set_trans(Tween.TRANS_CUBIC)
	
	await tween.finished
	camera_joueur.position_smoothing_enabled = false

func _avancer_perso(perso: Node2D, depart: Vector2, destination: Vector2, progression: float) -> void:
	perso.position = depart.lerp(destination, progression)

func _figer_pose_droite(perso: Node2D) -> void:
	var anim_player = perso.get_node("AnimationPlayer")
	anim_player.play("walkRight")
	anim_player.seek(0.0, true)
	anim_player.pause()
	
func declencher_entree_visiteurs(pos_spawn: Vector2, pos_cible: Vector2) -> void:
	
	if not is_instance_valid(instance_aziel):
		instance_aziel = AZIEL_SCENE.instantiate()
		instance_aziel.modulate.a = 0.0 # Préparation pour le fade-in
		add_child(instance_aziel)
		
	if not is_instance_valid(instance_pdg):
		instance_pdg = PDG_SCENE.instantiate()
		instance_pdg.modulate.a = 0.0 # Préparation pour le fade-in
		add_child(instance_pdg)
	

	# 1.5 Désactiver l'AnimationTree pour reprendre la main sur l'AnimationPlayer
	if instance_aziel.has_node("AnimationTree"):
		instance_aziel.get_node("AnimationTree").active = false
		
	if instance_pdg.has_node("AnimationTree"):
		instance_pdg.get_node("AnimationTree").active = false
	

	# 2. Placer les personnages au point d'entrée
	instance_aziel.global_position = pos_spawn
	instance_pdg.global_position = pos_spawn + Vector2(50, 0)
	
	var fade_tween = create_tween().set_parallel(true)
	fade_tween.tween_property(instance_aziel, "modulate:a", 1.0, 1.0)
	fade_tween.tween_property(instance_pdg, "modulate:a", 1.0, 1.0)
	
	# 3. Lancer les animations de marche
	instance_aziel.get_node("AnimationPlayer").play("walkUp")
	instance_pdg.get_node("AnimationPlayer").play("walkUp")
	
	# 4. Créer le mouvement (Tween)
	var tween = create_tween().set_parallel(true)
	tween.tween_property(instance_aziel, "global_position", pos_cible, 3.0)
	tween.tween_property(instance_pdg, "global_position", pos_cible + Vector2(50, 0), 3.0)
	
	
	await tween.finished
	
	
	# 5. Stopper les animations quand ils arrivent
	instance_aziel.get_node("AnimationPlayer").play("walkRight")
	instance_aziel.get_node("AnimationPlayer").seek(0.0, true)
	instance_aziel.get_node("AnimationPlayer").pause()
	
	instance_pdg.get_node("AnimationPlayer").play("walkRight")
	instance_pdg.get_node("AnimationPlayer").seek(0.1465, true)
	instance_pdg.get_node("AnimationPlayer").pause()
	
func orienter_zephyra_vers_la_gauche() -> void:
	var zephyra = get_node("CharacterBody2D") # Remplace par le chemin réel de ton nœud Zephyra
	var anim_player = zephyra.get_node("AnimationPlayer")
	
	anim_player.play("walkLeftWithLabCoat") # Utilise l'animation qui regarde à gauche
	anim_player.seek(0.0, true)  # On se met à la première frame
	anim_player.pause()
	
func faire_sortir_visiteur(perso: Node2D, destination_sortie: Vector2) -> void:
	if not is_instance_valid(perso):
		return
		
	var anim_player = perso.get_node("AnimationPlayer")
	anim_player.play("walkDown")
	var tween = create_tween().set_parallel(true)
	tween.tween_property(perso, "global_position", destination_sortie, 2.0)
	tween.tween_property(perso, "modulate:a", 0.0, 1.0)
	await tween.finished
	perso.queue_free()
	
func faire_tourner_et_avancer_aziel_gauche(distance: float) -> void:
	if not is_instance_valid(instance_aziel):
		return
		
	# 1. Changer l'animation pour le profil gauche
	var anim_player = instance_aziel.get_node("AnimationPlayer")
	anim_player.play("walkLeft")
	
	# 2. Calculer la nouvelle position (avancer vers la gauche = moins X)
	var pos_actuelle = instance_aziel.global_position
	var pos_cible = pos_actuelle - Vector2(distance, 0)
	
	# 3. Créer le mouvement
	var tween = create_tween()
	tween.tween_property(instance_aziel, "global_position", pos_cible, 1.0).set_trans(Tween.TRANS_SINE)
	
	# 4. Attendre la fin du mouvement puis figer la pose
	await tween.finished
	anim_player.seek(0.0, true)
	anim_player.pause()
	
func faire_avancer_aziel_haut(distance: float) -> void:
	if not is_instance_valid(instance_aziel):
		return
		
	# 1. Jouer l'animation de marche vers le haut
	var anim_player = instance_aziel.get_node("AnimationPlayer")
	anim_player.play("walkUp")
	
	# 2. Calculer la position cible (soustraire sur Y pour monter)
	var pos_actuelle = instance_aziel.global_position
	var pos_cible = pos_actuelle - Vector2(0, distance)
	
	# 3. Mouvement fluide
	var tween = create_tween()
	tween.tween_property(instance_aziel, "global_position", pos_cible, 1.0).set_trans(Tween.TRANS_SINE)
	
	# 4. Attendre et figer
	await tween.finished
	anim_player.seek(0.0, true)
	anim_player.pause()
	
func afficher_interface_quete():
	$CanvasLayer/PanelContainer.visible = true
	
# Ajoute cette fonction dans main.gd
func afficher_tutoriel() -> void:
	# Vérifie si le tuto n'est pas déjà présent pour éviter les doublons
	if has_node("TutorielOverlay"): 
		return
		
	var tuto_instance = preload("res://ui-ux/TutorielOverlay.tscn").instantiate()
	tuto_instance.name = "TutorielOverlay" # Important pour la vérification ci-dessus
	add_child(tuto_instance)
	tuto_instance.on_ferme.connect(_on_tutoriel_ferme)
	
func _on_tutoriel_ferme():
	afficher_interface_quete()
	Global.dialogue_en_cours = false
