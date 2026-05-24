extends CharacterBody2D

@export var speed = 80
@export var sprint_speed = 350
@export var dash_speed = 700

func _physics_process(delta):
	var velocity = Vector2.ZERO
	
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1.0
	else: if Input.is_action_pressed("ui_left"):
		velocity.x -= 1.0
	else: if Input.is_action_pressed("ui_up"):
		velocity.y += 1.0
	else: if Input.is_action_pressed("ui_down"):
		velocity.y -= 1.0
		
	move_and_slide()
	
	
	# sprints
	if Input.is_action_pressed("sprint"):
		current_speed = sprint_speed

	# direction
	var direction = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		direction.x += 1

	if Input.is_action_pressed("move_left"):
		direction.x -= 1

	if Input.is_action_pressed("move_down"):
		direction.y += 1

	if Input.is_action_pressed("move_up"):
		direction.y -= 1

	# dash
	if Input.is_action_just_pressed("dash"):
		current_speed = dash_speed

	velocity = direction.normalized() * current_speed

	move_and_slide()

	# interaction
	if Input.is_action_just_pressed("interact"):
		print("Document récupéré : trace du Projet Nox.")
