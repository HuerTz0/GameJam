@tool
extends PanelContainer

signal level_selected

@export var level_num = 1:
	set = set_level

@onready var label = $Label
func set_level(value):
	level_num = value
	if not is_inside_tree():
		await ready
	label.text = str(level_num)
func _on_gui_input(event):
	if event is InputEventMouseButton and event.pressed:
		level_selected.emit(level_num)
		print("Clicked level ", level_num)
