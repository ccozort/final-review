extends Node2D

const SPEED = 60

var direction = 1

@onready var ray_castdown: RayCast2D = $RayCastdown
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not ray_castdown.is_colliding():
		direction *= -1
		if direction == 1:
			animated_sprite_2d.flip_h = true
		else:
			animated_sprite_2d.flip_h = false
	position.x += direction * SPEED * delta
