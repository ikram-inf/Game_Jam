extends Area2D

@onready var popup = $"../PopUp"
var player_nearby = false
var deja_vu = false

func _ready() -> void:
	popup.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _input(event: InputEvent) -> void:
	if player_nearby and not deja_vu and event.is_action_pressed("Interaction"):
		deja_vu = true
		popup.show()
		await get_tree().create_timer(3.0).timeout
		popup.hide()

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_nearby = false
