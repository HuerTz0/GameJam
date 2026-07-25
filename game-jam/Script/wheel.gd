extends Sprite2D
@onready var wheel: Sprite2D = $"."
var parent_node: Node
var start = false
func _ready() -> void:
	parent_node = get_parent()
	start=true
func _physics_process(delta: float) -> void:
	if start:
		print(parent_node.rotation_degrees)
		wheel.rotation_degrees = parent_node.rotation_degrees
