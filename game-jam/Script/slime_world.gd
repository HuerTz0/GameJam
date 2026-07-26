extends Node2D
@onready var character_body_2d: CharacterBody2D = $CharacterBody2D
@export var reload_time: float = 1.0
@export var bgm: AudioStream
func _ready() -> void:
	GlobalMusic.set_volume(0.1)
	GlobalMusic.play_music(bgm)
	character_body_2d.timer.wait_time=reload_time
