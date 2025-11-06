extends Area2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_body_entered(body: Node2D) -> void:
	print("got food!") # Replace with function body.
	animation_player.play("pickup")
	body.stamina += 20
	#queue_free()

func fries():
	pass
