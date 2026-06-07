extends CharacterBody2D

func _ready():
	add_to_group("player")
	if Global.spawn_position != Vector2.ZERO:
		position = Global.spawn_position
		Global.spawn_position = Vector2.ZERO

# On ajoute une vitesse pour que le personnage ne bouge pas à 1 pixel par seconde
var SPEED = 150.0

func _physics_process(delta):
	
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
	# On normalise la vitesse pour éviter que le perso aille plus vite en diagonale
	if velocity.length() > 0:
		velocity = velocity.normalized() * SPEED
		
	if velocity == Vector2.ZERO:
		$AnimationTree.active = false
	else:
		$AnimationTree.active = true
		$AnimationTree.get("parameters/playback").travel("Walk")
		$AnimationTree.set("parameters/Walk/blend_position", velocity)
	move_and_slide()
	
