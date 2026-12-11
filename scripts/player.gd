extends CharacterBody2D


@export var speed := 100.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_dir: Vector2 = Vector2.DOWN

func _physics_process(delta: float) -> void:
	var dir := Input.get_vector("left","right","up","down")
	velocity = dir * speed
	
	if not dir.is_zero_approx():
		last_dir = dir
		update_move_animation(dir)
	else:
		animated_sprite.play("idle")

	move_and_slide()
	
func update_move_animation(dir: Vector2) -> void:	# dir is a 2d vector (0-1, 0-1)

	# if the character is moving horizontally, if the player moves left, flip h
	if absf(dir.x) > 0.01:
		animated_sprite.flip_h = dir.x < 0.0
	
	# pick dominant axis from the selection, its either (+y,-y, or x)
	if absf(dir.y) > absf(dir.x):	
		if dir.y > 0.0:		# -y is up
			animated_sprite.play("move_down")
		else:			# +y is up
			animated_sprite.play("move_up")
	else:
		animated_sprite.play("move_side")

	# update last dir to save here to control direction the player is facing
