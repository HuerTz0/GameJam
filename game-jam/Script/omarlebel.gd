extends Node2D
@onready var character_body_2d: CharacterBody2D = $CharacterBody2D

func _ready() -> void:
	character_body_2d.timer.wait_time=10
