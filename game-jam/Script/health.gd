class_name Health

extends Node

signal health_changed(diff: int)
signal health_depleted

@export var max_health: int : set = set_max_health, get = get_max_health
@export var i_frame_active: bool = false : set = set_invincible, get = get_invincible

@onready var health: int = max_health 

var i_timer: Timer = null

func set_max_health(value: int):
	max_health = value
	
	if health != max_health:
		health = max_health
func get_max_health() -> int:
	return max_health

func set_invincible(value: bool):
	i_frame_active = value

func get_invincible() -> bool:
	return i_frame_active

func set_health(hp: int):
	if hp > health and i_frame_active:
		return
	var clamped_value = clampi(hp, 0, max_health)
	
	if clamped_value != health:
		var difference = clamped_value - health
		health = hp
		health_changed.emit(difference)
		
		if health == 0:
			health_depleted.emit()
			
func get_health() -> int:
	return health
	
func set_temp_invincible(time: float):
	if i_timer == null:
		i_timer = Timer.new()
		i_timer.one_shot = true
		add_child(i_timer)
	if i_timer.timeout.is_connected(set_invincible):
		i_timer.timeout.disconnect(set_invincible)
	
	i_timer.set_wait_time(time)
	i_timer.timeout.connect(set_invincible.bind(false))
	i_frame_active = true
	i_timer.start()
