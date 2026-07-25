extends Area2D

@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("default")

func _process(_delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	# 1. Ensure the entering body has its own RayCast2D
	if body.has_node("RayCast2D"):
		var char_ray = body.get_node("RayCast2D") as RayCast2D
		
		# 2. Get global direction of the Character's RayCast
		var char_ray_dir = (char_ray.to_global(char_ray.target_position) - char_ray.global_position).normalized()
		
		# 3. Get global direction of the Box's RayCast
		var box_ray_dir = (ray_cast_2d.to_global(ray_cast_2d.target_position) - ray_cast_2d.global_position).normalized()
		
		# 4. Dot product: ~1.0 means pointing in the same direction
		var dot = char_ray_dir.dot(box_ray_dir)
		
		if dot > 0.99:
			animated_sprite_2d.play("activated")
