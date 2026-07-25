extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
func _on_body_entered(node) -> void:
	if node.has_method("flag_captured"):
		node.flag_captured()
