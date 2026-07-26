extends RigidBody2D
@onready var character_body_2d: CharacterBody2D = $"../../CharacterBody2D"
const force_strength: float = 500

var dir:float = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dir = character_body_2d.rotation


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	dir = character_body_2d.rotation
	apply_central_force(Vector2(-sin(dir),cos(dir)) * force_strength)
