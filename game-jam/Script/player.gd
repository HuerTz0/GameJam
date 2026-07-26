class_name Player
extends CharacterBody2D
# hello i am saving the repo
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var player_hurtbox: Hurtbox = $"Player Hurtbox"
@onready var timer: Timer = $Timer
@onready var camera_2d: Camera2D = $Camera2D
@onready var wheel: Sprite2D = $wheel
@onready var timedelayleft: Label = $timedelayleft
@onready var attack_collision: CollisionShape2D = $Hitbox/HitBox
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export_file("*.tscn") var curr_level: String
@onready var wheela: AudioStreamPlayer2D = $"Wheel Audio"
@onready var timerborder: Sprite2D = $timerborder

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const GRAV = 300.0
const SLOPE_ACCEL_BOOST = 27.5  # Increase this to go even faster down slopes!
const SCALE = 2


var delta_counter: float = 0.0
var is_turning: bool = false
var dir: int = 1
var delay: bool = true
var current_position: Vector2 = Vector2.ZERO
var zoomed_out: bool = false
var is_attacking: bool = false
var is_perpendicular = false
var velmag = 0

func _ready() -> void:
	timedelayleft.text = "Ready"
	camera_2d.zoom = Vector2(1, 1)
	wheel.scale = Vector2(4, 4)
	wheel.position = Vector2(460, -200)
	timedelayleft.scale = Vector2(2, 2)
	timedelayleft.position = Vector2(-480, -270)
	timerborder.position = Vector2(-441, -215)
	timerborder.scale = Vector2(3.5,2.5)
	attack_collision.disabled = true
	
	floor_snap_length = 0.0
	floor_stop_on_slope = false
	floor_max_angle = deg_to_rad(89.0)
	floor_constant_speed = true
	
	if Global.current_checkpoint_position != Vector2.INF:
		global_position = Global.current_checkpoint_position

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Left") and delay:
		is_turning = true
		dir = 1
		delay = false
		wheela.play()
		timer.start()
	
	if Input.is_action_just_pressed("Right") and delay:
		is_turning = true
		dir = -1
		delay = false
		wheela.play()
		timer.start()
		
	if Input.is_action_just_pressed("90Left") and delay:
		is_turning = true
		dir = 2
		delay = false
		wheela.play()
		timer.start()
		
	if Input.is_action_just_pressed("90Right") and delay:
		is_turning = true
		dir = -2
		delay = false
		wheela.play()
		timer.start()
	
	if Input.is_action_just_pressed("Space"):
		zoomed_out = !zoomed_out
	if Input.is_action_just_pressed("Attack"):
		if is_attacking or is_on_floor() or is_perpendicular:
			return
		_perform_attack()
	if Input.is_action_just_pressed("Level"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/AllLevels.tscn")
		return
		
	if zoomed_out:
		camera_2d.zoom = Vector2(1, 1) / SCALE
		wheel.scale = SCALE * Vector2(4, 4)
		wheel.position = SCALE * Vector2(460, -200)
		timedelayleft.scale = SCALE * Vector2(2, 2)
		timedelayleft.position = SCALE * Vector2(-480, -270)
		timerborder.position = SCALE *Vector2(-441, -215)
		timerborder.scale = SCALE *Vector2(3.5,2.5)
	else:
		camera_2d.zoom = Vector2(1, 1)
		wheel.scale = Vector2(4, 4)
		wheel.position = Vector2(460, -200)
		timedelayleft.scale = Vector2(2, 2)
		timedelayleft.position = Vector2(-480, -270)
		timerborder.position = Vector2(-441, -215)
		timerborder.scale = Vector2(3.5,2.5)

func _physics_process(delta: float) -> void:
	up_direction = Vector2.UP.rotated(rotation)

	var raycast_is_touching = ray_cast_2d.is_colliding()
	is_perpendicular = false
	
	if raycast_is_touching:
		var ray_direction = (ray_cast_2d.to_global(ray_cast_2d.target_position) - ray_cast_2d.global_position).normalized()
		var surface_normal = ray_cast_2d.get_collision_normal()
		var dot = ray_direction.dot(surface_normal)
		is_perpendicular = dot < -0.99

	var world_gravity = Vector2.DOWN.rotated(rotation) * GRAV

	# --- SLOPE SLIDING VS FLAT STOPPING LOGIC ---
	if raycast_is_touching and is_perpendicular:
		# Ground hit: Freeze all sliding instantly on flat/perpendicular surfaces
		velocity = Vector2.ZERO
	elif is_on_floor():
		var floor_normal = get_floor_normal()
		if floor_normal.is_zero_approx():
			floor_normal = Vector2.UP
		var slope_gravity = world_gravity.slide(floor_normal)
		velocity += slope_gravity * SLOPE_ACCEL_BOOST * delta
	else:	
		# Free air gravity
		velocity += world_gravity * delta

	# Turning Logic
	if is_turning:
		rotation_degrees += delta * 45.0 * dir
		velocity = Vector2.ZERO
		delta_counter += delta
		
		if delta_counter >= 1.0:
			delta_counter = 0.0
			is_turning = false

	# Apply Movement
	move_and_slide()
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		if collision.get_collider().name == "hazard":
			get_tree().change_scene_to_file.call_deferred(curr_level)
			return
			
	#ANIMATION :(
	velmag = velocity.length()
	if velmag > 350 and !is_attacking:
		animated_sprite_2d.play("stage5")
	elif velmag > 250 and !is_attacking:
		animated_sprite_2d.play("stage4")
	elif velmag > 150 and !is_attacking:
		animated_sprite_2d.play("stage3")
	elif velmag > 50 and !is_attacking:
		animated_sprite_2d.play("stage2")
	elif is_attacking:
		animated_sprite_2d.play("attack")
	else:
		animated_sprite_2d.play("stage1")
	
	
	
	
	# UI Timer Update
	if not delay:
		timedelayleft.text = "%.2f" % timer.time_left
	else:
		timedelayleft.text = "Ready"
func take_damage() -> void:
	spiked() # Calls your checkpoint reload logic!
func spiked() -> void:
	var reset = position
	get_tree().call_deferred("reload_current_scene")
	position = reset

func flag_captured() -> void:
	current_position = position

func _on_timer_timeout() -> void:
	delay = true

func _on_player_hurtbox_body_entered(_body: Node2D) -> void:
	pass

func _on_player_hurtbox_area_entered(_area: Area2D) -> void:
	pass
func _perform_attack() -> void:
	is_attacking = true
	attack_collision.disabled = false
	audio.play()
	await get_tree().create_timer(0.5).timeout
	audio.stop()
	attack_collision.disabled = true
	is_attacking = false
