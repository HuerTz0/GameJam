@tool
extends PanelContainer


@onready var label = $Label
@export_file("*.tscn") var next_level: String
@export var level_num = 1:
	set = set_level


func set_level(value):
	level_num = value
	if is_node_ready():
		label.text = "Level: " + str(level_num)
func _ready():
	label.text = "Level: " + str(level_num)
	
func _on_gui_input(event):
	if event is InputEventMouseButton and event.pressed:
		print("Clicked level ", level_num)
		if(next_level!=""):
			get_tree().call_deferred("change_scene_to_file", next_level)
		else:
			print("Error: Scene could not load")
