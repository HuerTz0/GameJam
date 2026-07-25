class_name Health

extends Node

signal health_changed(diff: int)
signal health_depleted

@export var max_health: int = 3 : set = set_max_health, get = get_max_health

func set_max_health(value: int):
	max_health = value

func get_max_health() -> int:
	return max_health
