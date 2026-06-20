extends CharacterBody2D

const MENU_PAUSE = preload("res://ui-ux/menu.tscn")
var instance_menu_pause = null

func _ready():
	add_to_group("player")
	if Global.spawn_position != Vector2.ZERO:
		position = Global.spawn_position
		Global.spawn_position = Vector2.ZERO

var SPEED = 150.0

func _physics_process(delta):
	if Input.is_action_just_pressed("Pause") and not Global.dialogue_en_cours:
		_toggle_menu_pause()

	if get_tree().paused or Global.dialogue_en_cours:
		$AnimationTree.active = false
		return

	velocity = Vector2.ZERO 
	
	if Input.is_action_pressed("Droite"):
		velocity.x += 1
	if Input.is_action_pressed("Gauche"):
		velocity.x -= 1
	if Input.is_action_pressed("Avancer"):
		velocity.y -= 1
	if Input.is_action_pressed("Reculer"):
		velocity.y += 1
	if Input.is_action_pressed("Sprint"):
		SPEED = 400.0
	else:
		SPEED = 150.0
	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		
	if velocity == Vector2.ZERO:
		$AnimationTree.active = false
	else:
		$AnimationTree.active = true
		$AnimationTree.get("parameters/playback").travel("Walk")
		$AnimationTree.set("parameters/Walk/blend_position", velocity)
	move_and_slide()


func _toggle_menu_pause() -> void:
	if instance_menu_pause == null:
		instance_menu_pause = MENU_PAUSE.instantiate()
		instance_menu_pause.process_mode = Node.PROCESS_MODE_ALWAYS
		get_tree().root.add_child(instance_menu_pause)
		instance_menu_pause.demande_fermeture.connect(_fermer_menu_pause)
		get_tree().paused = true
	else:
		_fermer_menu_pause()

func _fermer_menu_pause() -> void:
	if instance_menu_pause:
		if instance_menu_pause.is_connected("demande_fermeture", _fermer_menu_pause):
			instance_menu_pause.demande_fermeture.disconnect(_fermer_menu_pause)
		
		instance_menu_pause.queue_free()
		instance_menu_pause = null
		get_tree().paused = false
