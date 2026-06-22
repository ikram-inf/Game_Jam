extends Node2D
@export var vitesse: float = 100.0
var velocity: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	if velocity == Vector2.ZERO:
		$AnimationTree.active = false
	else:
		$AnimationTree.active = true
		$AnimationTree.get("parameters/playback").travel("Walk")
		$AnimationTree.set("parameters/Walk/blend_position", velocity)
		position += velocity * delta
