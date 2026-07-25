extends CharacterBody2D

@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var player_hurtbox: Hurtbox = $"Player Hurtbox"
@onready var timer: Timer = $Timer
@onready var camera_2d: Camera2D = $Camera2D
@onready var wheel: Sprite2D = $wheel
@onready var timedelayleft: Label = $timedelayleft

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const GRAV = 200.0
const SCALE = 2

var delta_counter: float = 0.0
var is_turning: bool = false
var dir: int = 1
var delay: bool = true
var current_position: Vector2 = Vector2.ZERO
var zoomed_out: bool = false

func _ready():
	timedelayleft.text = "Ready"
	camera_2d.zoom = Vector2(2, 2)
	wheel.scale = Vector2(2, 2)
	wheel.position= Vector2(230,-100)
	timedelayleft.scale = Vector2(1,1)
	timedelayleft.position = Vector2(-230,-100)

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Left") and delay:
		is_turning = true
		dir = 1
		delay=false
		timer.start()
	
	if Input.is_action_just_pressed("Right") and delay:
		is_turning = true
		dir = -1
		delay=false
		timer.start()
	if Input.is_action_just_pressed("90Left") and delay:
		is_turning = true
		dir = 2
		delay =false
		timer.start()
	if Input.is_action_just_pressed("90Right") and delay:
		is_turning = true
		dir = -2
		delay = false
		timer.start()
	# 3. Turning Logic
	
	if Input.is_action_just_pressed("Space"):
		if zoomed_out:
			zoomed_out=false
		else:
			zoomed_out=true
	if zoomed_out:
		camera_2d.zoom = Vector2(2, 2)/SCALE
		wheel.scale = SCALE*Vector2(2,2)
		wheel.position= SCALE*Vector2(230,-100)
		timedelayleft.scale = SCALE*Vector2(1,1)
		timedelayleft.position = SCALE*Vector2(-230,-100)
	else:
		camera_2d.zoom = Vector2(2, 2)
		wheel.scale = Vector2(2, 2)
		wheel.position= Vector2(230,-100)
		timedelayleft.scale = Vector2(1,1)
		timedelayleft.position = Vector2(-230,-100)

func _physics_process(delta: float) -> void:
	var raycast_is_touching = ray_cast_2d.is_colliding()
	var is_perpendicular = false
	
	if raycast_is_touching:
		# Calculate global ray direction & collision normal dynamically each frame
		var ray_direction = (ray_cast_2d.to_global(ray_cast_2d.target_position) - ray_cast_2d.global_position).normalized()
		var surface_normal = ray_cast_2d.get_collision_normal()
		# Check if ray points directly opposite to surface normal (-1.0 dot product)
		# Using a tiny tolerance threshold (< -0.99) handles floating point errors smoothly
		var dot = ray_direction.dot(surface_normal)
		is_perpendicular = dot < -0.99
	# 1. Gravity Logic
	if not raycast_is_touching or not is_perpendicular:
		# Apply gravity if not touching OR if touching at an angle
		velocity.x += GRAV * delta * -sin(rotation)
		velocity.y += GRAV * delta * cos(rotation)
	else:
		# Touching AND perpendicular -> freeze gravity
		velocity = Vector2.ZERO
	# 2. Input Logic
	if is_turning:
		rotation_degrees += delta * 45.0 * dir
		velocity = Vector2.ZERO
		delta_counter += delta
		
		if delta_counter >= 1.0:
			delta_counter = 0.0
			is_turning = false
	# 4. Apply Physics Movement
	move_and_slide()
	
	
		
	if delay!=true:
		timedelayleft.text = "%.2f" % timer.time_left
	else:
		timedelayleft.text = "Ready"
func spiked() -> void:
	get_tree().call_deferred("reload_current_scene")
func flag_captured() -> void:
	current_position = position

func _on_timer_timeout() -> void:
	delay=true


func _on_player_hurtbox_body_entered(_body: Node2D) -> void:
	pass # Replace with function body.


func _on_player_hurtbox_area_entered(_area: Area2D) -> void:
	pass # Replace with function body.
