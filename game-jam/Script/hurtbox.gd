class_name Hurtbox 
extends Area2D

signal received_damage(damage: int)

@export var HP: Health

func _ready():
	connect("area_entered", _on_area_entered)
	
func _on_area_entered(hitbox: Hitbox) -> void:
	if hitbox != null:
		HP.set_health(HP.health - hitbox.damage)
		received_damage.emit(hitbox.damage)
