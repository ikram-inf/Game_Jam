extends Control

var musique_menu: AudioStreamPlayer

func _ready():
	Musique.jouer("res://musique/Menu_jeu Mp.mp3")
	
	var hour = Time.get_datetime_dict_from_system()["hour"]
	
	$"ParallaxBackground - JOUR".visible = false
	$"ParallaxBackground - AUBE_CREPUSCULE".visible = false
	$"ParallaxBackground - NUIT".visible = false
	
	if hour >= 8 and hour < 18:
		$"ParallaxBackground - JOUR".visible = true
	elif (hour >= 6 and hour < 8) or (hour >= 18 and hour < 21):
		$"ParallaxBackground - AUBE_CREPUSCULE".visible = true
	else:
		$"ParallaxBackground - NUIT".visible = true
		
	musique_menu = AudioStreamPlayer.new()
	musique_menu.stream = load("res://musique/default.mp3")
	musique_menu.bus = "Musique"
	add_child(musique_menu)
	musique_menu.play()

		
func _process(delta):
	for bg in [$"ParallaxBackground - JOUR", $"ParallaxBackground - AUBE_CREPUSCULE", $"ParallaxBackground - NUIT"]:
		if bg.visible:
			bg.scroll_offset.x -= 20 * delta

func _on_nouvelle_partie_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

func _on_parametres_pressed() -> void:
	$"NOUVELLE PARTIE".visible = false
	$"CHARGER UNE PARTIE".visible = false
	$"PARAMETRES".visible = false
	$"CREDITS".visible = false
	$TextureRect.visible = false
	var parametres = preload("res://ui-ux/parametres.tscn").instantiate()
	add_child(parametres)
	parametres.on_ferme.connect(_on_parametres_ferme)

func _on_parametres_ferme():
	$"NOUVELLE PARTIE".visible = true
	$"CHARGER UNE PARTIE".visible = true
	$"PARAMETRES".visible = true
	$"CREDITS".visible = true
	$TextureRect.visible = true

func _on_credits_pressed() -> void:
	$"NOUVELLE PARTIE".visible = false
	$"CHARGER UNE PARTIE".visible = false
	$"PARAMETRES".visible = false
	$"CREDITS".visible = false
	$TextureRect.visible = false
	var parametres = preload("res://ui-ux/credits.tscn").instantiate()
	add_child(parametres)
	parametres.on_ferme.connect(_on_parametres_ferme)

func _on_credits_ferme():
	$"NOUVELLE PARTIE".visible = true
	$"CHARGER UNE PARTIE".visible = true
	$"PARAMETRES".visible = true
	$"CREDITS".visible = true
	$TextureRect.visible = true

func _on_charger_une_partie_pressed() -> void:
	$"NOUVELLE PARTIE".visible = false
	$"CHARGER UNE PARTIE".visible = false
	$"PARAMETRES".visible = false
	$"CREDITS".visible = false
	$TextureRect.visible = false
	var parametres = preload("res://ui-ux/charger_partie.tscn").instantiate()
	add_child(parametres)
	parametres.on_ferme.connect(_on_parametres_ferme)
