extends Node
class_name BoxManager

# Drag and drop your box scenes/instances here IN ORDER in the Inspector
@export var sequence_boxes: Array[Area2D] = []
@export var connected_door: StaticBody2D

var current_step: int = 0

func _ready() -> void:
	# Loop through all assigned boxes and connect their activation signals
	for i in range(sequence_boxes.size()):
		var box = sequence_boxes[i]
		if box:
			box.activated.connect(_on_box_activated.bind(i))

func _on_box_activated(box_index: int) -> void:
	# Check if player activated the CORRECT box next in line
	if box_index == current_step:
		print("Correct box activated: ", box_index + 1)
		sequence_boxes[box_index].set_is_active(true)
		current_step += 1
		
		# Check if the entire sequence is complete
		if current_step >= sequence_boxes.size():
			_on_sequence_complete()
	else:
		# Player stepped on the WRONG box in sequence -> Reset
		print("Wrong order! Resetting sequence...")
		_reset_sequence()

func _reset_sequence() -> void:
	current_step = 0
	for box in sequence_boxes:
		if box:
			box.set_is_active(false)

func _on_sequence_complete() -> void:
	print("Puzzle Solved! All boxes activated in order.")
	connected_door._open()
	# Add any reward logic here (e.g., open a door, play a victory sound)
