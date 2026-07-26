extends GridContainer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@export var bgm: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalMusic.play_music(bgm)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
