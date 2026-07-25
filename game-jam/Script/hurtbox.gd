class_name Hurtbox
extends Area2D

@onready var character: CharacterBody2D = $".."

func _on_area_entered(area: Area2D) -> void:
	var hitbox = area as Hitbox
	if hitbox == null:
		return

	# If the parent character has a take_damage function, call it!
	if character.has_method("take_damage"):
		character.take_damage()
	# Fallback: if they just have a generic die function
	elif character.has_method("die"):
		character.die()
