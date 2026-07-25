extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var delta_counter: float = 0
var is_turning: bool = false
var rotation_degree: float = -(PI/2)
var dir: int = 1



func _physics_process(delta: float) -> void:
	var raycast_is_touching = ray_cast_2d.is_colliding()
	if not raycast_is_touching:
		# 'rotation' is already built-in and kept in radians automatically!
		velocity.x += 50 * delta * -sin(rotation)
		velocity.y += 50 * delta * cos(rotation)
	else:
		velocity.x =0
		velocity.y =0
	if Input.is_action_just_pressed("Right"):
		is_turning = true
		dir = 1
	if Input.is_action_just_pressed("Left"):
		is_turning = true
		dir = -1
	if is_turning:
		rotation_degrees += delta * 45 *dir
		delta_counter += delta
	if delta_counter > 1:
		delta_counter = 0
		is_turning=false
	print(delta)

	move_and_slide()

	
