class_name Hurtbox
extends Area2D

@onready var character_body_2d: CharacterBody2D = $".."

@warning_ignore("unused_signal")
signal received_damage(damage: int)

@export var HP: Health

func _ready():
	connect("area_entered", _on_area_entered)

func _on_area_entered(area: Area2D) -> void:
	var hitbox = area as Hitbox
	if hitbox != null and character_body_2d.has_method("spiked"):
		character_body_2d.spiked()
	elif hitbox != null and character_body_2d.has_method("dies"):
		character_body_2d.dies()
