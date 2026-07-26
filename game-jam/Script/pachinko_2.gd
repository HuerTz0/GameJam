#fix attempt
extends Node2D
@onready var character_body_2d: CharacterBody2D = $CharacterBody2D
@export var reload_time: float = 1.0
func _ready() -> void:
	character_body_2d.timer.wait_time=reload_time
