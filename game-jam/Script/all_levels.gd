extends GridContainer
@export var bgm: AudioStream

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalMusic.play_music(bgm)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Level 1"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/soren_level.tscn")
	if Input.is_action_just_pressed("Level 2"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/omarlebel.tscn")
	if Input.is_action_just_pressed("Level 3"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/Pachinko2.tscn")
	if Input.is_action_just_pressed("Level 4"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/slime_world.tscn")
	if Input.is_action_just_pressed("Intro"):
		get_tree().call_deferred("change_scene_to_file","res://Scene/intro.tscn")
	
