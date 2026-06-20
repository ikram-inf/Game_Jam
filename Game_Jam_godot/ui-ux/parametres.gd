extends Control

signal on_ferme

var vitesse_texte = 1.0
const ACTIONS = ["Avancer", "Reculer", "Gauche", "Droite", "Sprint"]

var en_attente_touche = false
var bouton_actif = null
var action_active = ""

func _ready():
	charger_touches()
	mettre_a_jour_boutons()

func mettre_a_jour_boutons():
	var mapping = {
		"Avancer": $"Panel/ParametresTouches/Conteneur HBOX - AVANCER ET RECULER/HBoxContainer - AVANCER/premiereToucheAvancer",
		"Reculer": $"Panel/ParametresTouches/Conteneur HBOX - AVANCER ET RECULER/HBoxContainer - RECULER/premierBoutonReculer",
		"Droite": $"Panel/ParametresTouches/Conteneur HBOX - DROITE ET GAUCHE/HBoxContainer - DROITE/premiereToucheDroite",
		"Gauche": $"Panel/ParametresTouches/Conteneur HBOX - DROITE ET GAUCHE/HBoxContainer - GAUCHE/premiereToucheGauche",
		"Sprint": $"Panel/ParametresClassiques/HBoxContainer - SPRINT/premiereToucheSprint"
	}
	
	for action in mapping:
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			mapping[action].text = OS.get_keycode_string(events[0].physical_keycode)

func _on_touche_pressed(action: String, bouton: Button):
	en_attente_touche = true
	bouton_actif = bouton
	action_active = action
	bouton.text = "..."

func _input(event):
	if en_attente_touche and event is InputEventKey and event.pressed:
		
		if event.physical_keycode == KEY_ESCAPE:
			@warning_ignore("confusable_local_declaration")
			var events = InputMap.action_get_events(action_active)
			if events.size() > 0:
				bouton_actif.text = OS.get_keycode_string(events[0].physical_keycode)
			en_attente_touche = false
			get_viewport().set_input_as_handled()
			return
		
		if event.physical_keycode < KEY_A or event.physical_keycode > KEY_Z:
			get_viewport().set_input_as_handled()
			return
		
		if event.physical_keycode in [KEY_E, KEY_X]:
			get_viewport().set_input_as_handled()
			return
		
		for action in ACTIONS:
			if action == action_active:
				continue
			for e in InputMap.action_get_events(action):
				if e is InputEventKey and e.physical_keycode == event.physical_keycode:
					get_viewport().set_input_as_handled()
					return
					
		var events = InputMap.action_get_events(action_active)
		
		var touches_secondaires = []
		for i in range(1, events.size()):
			touches_secondaires.append(events[i])
		
		for e in events:
			InputMap.action_erase_event(action_active, e)
		
		var new_event = InputEventKey.new()
		new_event.physical_keycode = event.physical_keycode
		InputMap.action_add_event(action_active, new_event)
		
		for e in touches_secondaires:
			InputMap.action_add_event(action_active, e)
		
		bouton_actif.text = OS.get_keycode_string(new_event.physical_keycode)
		
		sauvegarder_touches()
		en_attente_touche = false
		get_viewport().set_input_as_handled()

func sauvegarder_touches():
	var config = ConfigFile.new()
	for action in ACTIONS:
		var events = InputMap.action_get_events(action)
		if events.size() > 0 and events[0] is InputEventKey:
			config.set_value("touches", action, events[0].physical_keycode)
	config.set_value("parametres", "vitesse_texte", vitesse_texte)
	config.save("user://touches.cfg")

func charger_touches():
	var config = ConfigFile.new()
	if config.load("user://touches.cfg") != OK: return
	
	for action in ACTIONS:
		if config.has_section_key("touches", action):
			var code = config.get_value("touches", action)
			if code is int:
				var events = InputMap.action_get_events(action)
				
				var touches_secondaires = []
				for i in range(1, events.size()):
					touches_secondaires.append(events[i])
				
				for e in events:
					InputMap.action_erase_event(action, e)
				
				var e = InputEventKey.new()
				e.physical_keycode = code
				InputMap.action_add_event(action, e)
				
				for sec in touches_secondaires:
					InputMap.action_add_event(action, sec)
					
	if config.has_section_key("parametres", "vitesse_texte"):
		vitesse_texte = config.get_value("parametres", "vitesse_texte")
		$"Panel/ParametresClassiques/HBoxContainer - TEXT SPEED/pourcentage".text = str(int(vitesse_texte * 100)) + " %"
		Global.vitesse_texte = 0.02 / vitesse_texte

func _on_premiere_touche_avancer_pressed(): _on_touche_pressed("Avancer", $"Panel/ParametresTouches/Conteneur HBOX - AVANCER ET RECULER/HBoxContainer - AVANCER/premiereToucheAvancer")
func _on_premier_bouton_reculer_pressed(): _on_touche_pressed("Reculer", $"Panel/ParametresTouches/Conteneur HBOX - AVANCER ET RECULER/HBoxContainer - RECULER/premierBoutonReculer")
func _on_premiere_touche_droite_pressed(): _on_touche_pressed("Droite", $"Panel/ParametresTouches/Conteneur HBOX - DROITE ET GAUCHE/HBoxContainer - DROITE/premiereToucheDroite")
func _on_premiere_touche_gauche_pressed(): _on_touche_pressed("Gauche", $"Panel/ParametresTouches/Conteneur HBOX - DROITE ET GAUCHE/HBoxContainer - GAUCHE/premiereToucheGauche")
func _on_premiere_touche_sprint_pressed(): _on_touche_pressed("Sprint", $"Panel/ParametresClassiques/HBoxContainer - SPRINT/premiereToucheSprint")
func _on_bouton_retour_pressed(): 
	on_ferme.emit()
	queue_free()

var est_plein_ecran = false

func _on_bouton_off_on_pressed():
	if est_plein_ecran:
		$"Panel/ParametresClassiques/HBoxContainer - FULLSCREEN/boutonOffOn".text = "OFF"
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		est_plein_ecran = false
	else:
		$"Panel/ParametresClassiques/HBoxContainer - FULLSCREEN/boutonOffOn".text = "ON"
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		est_plein_ecran = true	

func _on_bouton_diminuer_pressed() -> void:
	vitesse_texte = clamp(roundi(vitesse_texte * 10 - 1), 1, 10) / 10.0
	$"Panel/ParametresClassiques/HBoxContainer - TEXT SPEED/pourcentage".text = str(int(vitesse_texte * 100)) + " %"
	Global.vitesse_texte = 0.02 / vitesse_texte
	sauvegarder_touches()

func _on_bouton_augmenter_pressed() -> void:
	vitesse_texte = clamp(roundi(vitesse_texte * 10 + 1), 1, 10) / 10.0
	$"Panel/ParametresClassiques/HBoxContainer - TEXT SPEED/pourcentage".text = str(int(vitesse_texte * 100)) + " %"
	Global.vitesse_texte = 0.02 / vitesse_texte
	sauvegarder_touches()
