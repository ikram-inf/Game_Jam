extends Area2D

@export var zone_id: String = "zone_argent"
var player_nearby = false
var deja_vu = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _input(event: InputEvent) -> void:
	if player_nearby and not deja_vu and event.is_action_pressed("Interagir"):
		deja_vu = true
		get_parent().get_node("money").visible = false
		DialogueManager.show_dialogue_balloon_scene(
			load("res://dialogue_balloon.tscn"),
			load("res://intro.dialogue"),
			"argent"
		)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		player_nearby = false
