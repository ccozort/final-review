extends CharacterBody2D
@onready var health_bar: ProgressBar = $health_bar
@onready var ray_castdown: RayCast2D = $ray_castdown
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var SPEED = 60
var direction = 1
var health = 100

func _physics_process(delta: float) -> void:
	update_health()
	if not ray_castdown.is_colliding():
		direction *= -1
		if direction == 1:
			animated_sprite_2d.flip_h = true
		else:
			animated_sprite_2d.flip_h = false
	position.x += direction * SPEED * delta


func update_health():
	health_bar.value = health
