extends Node

var current_checkpoint_position: Vector2 = Vector2.INF

# Called when the node enters the scene tree for the first time.
func set_check(pos: Vector2) -> void:
	current_checkpoint_position = pos

func clear_checkpoint() -> void:
	current_checkpoint_position = Vector2.INF
