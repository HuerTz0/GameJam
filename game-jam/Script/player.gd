extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var is_turning: bool = false
var rotation_degree: float = -PI/2

func start_turn_cooldown() -> void:
	is_turning = true
	
	await get_tree().create_timer(0.2).timeout
	
	is_turning = false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	var raycast_is_touching = ray_cast_2d.is_colliding()
	if not raycast_is_touching:
		velocity.x += 10 * delta * cos(rotation_degree)
		velocity.y += 10 * delta * sin(rotation_degree)
	if Input.is_action_just_pressed("Right"):
		rotation_degree += PI/4
		get_node("$.").rotation = rotation_degree
	if Input.is_action_just_pressed("Left"):
		rotation_degree -= PI/4
		get_node("$.").rotation = rotation_degree
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	move_and_slide()

	
