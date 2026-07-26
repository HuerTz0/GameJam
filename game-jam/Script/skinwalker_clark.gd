extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D2
@onready var background_2: Sprite2D = $background2
@onready var timer_2: Timer = $timer2
@onready var leg_2: Sprite2D = $leg2
@onready var leg_1: Sprite2D = $leg1

var velmag:float = 0
const mult= 5
var timelefttimer2:float=0
var timer2start:bool = false
var timepass: float = 0

func _ready() -> void:
	background_2.modulate.a=0
	leg_1.modulate.a=0
	leg_2.modulate.a=0
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if timer2start == true:
		background_2.modulate.a+=delta
		leg_1.modulate.a+=delta
		leg_2.modulate.a+=delta
		timepass+=delta
		if timepass>1:
			timer2start=false
		
	if velmag<5000:
		velocity.y+=10
	move_and_slide()
	velmag = velocity.y
	if velmag > mult*350:
		animated_sprite_2d.play("stage5")
	elif velmag > mult*250:
		animated_sprite_2d.play("stage4")
	elif velmag > mult*150:
		animated_sprite_2d.play("stage3")
	elif velmag > mult*50:
		animated_sprite_2d.play("stage2")
	else:
		animated_sprite_2d.play("stage1")


func _on_timer_1_timeout() -> void:
	timer_2.start()
	timer2start=true
	

func _on_timer_2_timeout() -> void:
	pass
