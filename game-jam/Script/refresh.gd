extends Area2D
@onready var timer: Timer = $Timer
@onready var refreshsprite: AnimatedSprite2D = $refreshsprite

var delay: bool = false
func _on_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	timer.start()
	refreshsprite.play("active")
	if body.name == "CharacterBody2D":
		body.delay=true


func _on_timer_timeout() -> void:
	refreshsprite.play("not active")
