extends Node2D

@onready var animated_sprite: AnimatedSprite2D = %AnimatedSprite2D				# % access as unique name, had to right click the node
@onready var click_area: Area2D = $ClickArea 		# path is relative to cabinet
@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

var is_open := false

func _ready() -> void:
	click_area.input_event.connect(_on_input_event)
	
func _on_input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if is_open:
			audio_stream_player.pitch_scale = 1
			audio_stream_player.play()
			animated_sprite.play("close")
			is_open = false 
		else:
			
			audio_stream_player.pitch_scale = 0.8
			audio_stream_player.play()
			animated_sprite.play("open")
			is_open = true
		print(is_open)
	
