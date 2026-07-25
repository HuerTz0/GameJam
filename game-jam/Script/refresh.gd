extends Area2D
@onready var timer: Timer = $Timer
@onready var refreshsprite: AnimatedSprite2D = $refreshsprite


func _on_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	timer.start()
	refreshsprite.play("active")
	body.delay=true


func _on_timer_timeout() -> void:
	refreshsprite.play("not active")
