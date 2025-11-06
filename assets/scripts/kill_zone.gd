extends Area2D

@onready var timer: Timer = $Timer
@onready var ded_sound: AudioStreamPlayer2D = $ded_sound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_body_entered(body: Node2D) -> void:
	if body.health < 26:
		body.health = 0
		var randnum = randi_range(-10000, -5000)
		print(randnum)
		body.is_alive = false
		ded_sound.play()
		print("you died!") # Replace with function body.
		Engine.time_scale = 0.8
		body.velocity.y = randnum
		body.get_node("CollisionShape2D").queue_free()
		timer.start()
	else:
		body.health -= 25

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
	
