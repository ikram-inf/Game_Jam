extends Control

func _ready():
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
		
func _process(delta):
	for bg in [$"ParallaxBackground - JOUR", $"ParallaxBackground - AUBE_CREPUSCULE", $"ParallaxBackground - NUIT"]:
		if bg.visible:
			bg.scroll_offset.x -= 20 * delta


func _on_nouvelle_partie_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")
