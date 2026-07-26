extends StaticBody2D
@onready var doorway: CollisionShape2D = $doorway
@onready var door_anim: AnimatedSprite2D = $"static body 2d"
@onready var door_sound: AudioStreamPlayer2D = $"../Door Sound"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door_anim.play("closed")
func _open() -> void:
	doorway.set_deferred("disabled", true)
	door_sound.play()
	door_anim.play("opening")
	print("door is disabled")
func _on_animated_sprtie_2d_animation_finished() -> void:
	if door_anim.animation == "opening":
		door_anim.play("open")
