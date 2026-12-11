extends Area2D

signal cabinet_click

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		cabinet_click.emit()
		print("cabitnet click") 
		
