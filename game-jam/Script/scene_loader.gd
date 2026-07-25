extends Area2D
@export_file("*.tscn") var next_level: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	print("Something Entered")
	if(body is Player or body.get_parent() is Player):
		print("A player entered")
		if(next_level!=""):
			get_tree().call_deferred("change_scene_to_file", next_level)
			print("TS HIT")
			if(Global.has_method("clear_checkpoint")):
				Global.clear_checkpoint()
		else:
			print("Error! Level could not be loaded properly!")
