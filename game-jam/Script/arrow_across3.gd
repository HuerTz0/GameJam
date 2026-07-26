extends Area2D

signal activated

@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var number_sprite: AnimatedSprite2D = $NumberSprite
@export var number_animation: String = "3"
@onready var arrow3: AudioStreamPlayer2D = $"../ArrowTile Sound 3"

var is_active: bool = false

func _ready() -> void:
	animated_sprite_2d.play("default")
	if number_sprite:
		number_sprite.play(number_animation)

# MAKE SURE this function is connected via the Signals tab to 'body_entered'!
func _on_body_entered(body: Node2D) -> void:
	if is_active:
		return

	# Check if the colliding body (Player) has a RayCast2D
	if body.has_node("RayCast2D"):
		var char_ray = body.get_node("RayCast2D") as RayCast2D
		
		# Get global direction vectors
		var char_ray_dir = (char_ray.to_global(char_ray.target_position) - char_ray.global_position).normalized()
		var box_ray_dir = (ray_cast_2d.to_global(ray_cast_2d.target_position) - ray_cast_2d.global_position).normalized()
		
		# If pointing in the same direction (> 0.99 dot product)
		if char_ray_dir.dot(box_ray_dir) > 0.99:
			activated.emit()

func set_is_active(active: bool) -> void:
	is_active = active
	if is_active:
		arrow3.play()
		animated_sprite_2d.play("activated")
	else:
		animated_sprite_2d.play("default")
