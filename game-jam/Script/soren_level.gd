extends Node2D
@export var bgm: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalMusic.set_volume(0.4)
	GlobalMusic.play_music(bgm)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
