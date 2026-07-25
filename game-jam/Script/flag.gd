extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var captured: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.play("down")
	
func _on_body_entered(node) -> void:
	if node.has_method("flag_captured"):
		Global.set_check(global_position)
		if !captured:
			animated_sprite_2d.play("achieving")
		captured=true
		
func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "achieving":
		animated_sprite_2d.play("achieved")
