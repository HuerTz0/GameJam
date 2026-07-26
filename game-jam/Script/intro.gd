extends Node2D
@export var bgm: AudioStream
var is_read: bool = false
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalMusic.play_music(bgm)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_anything_pressed() and is_read:
		get_tree().call_deferred("change_scene_to_file","res://Scene/AllLevels.tscn" )


func _on_timer_timeout() -> void:
	is_read = true# Replace with function body.
