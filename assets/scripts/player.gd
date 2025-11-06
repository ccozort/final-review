extends CharacterBody2D 	 	
@onready var game_manager: Node = %GameManager
@onready var healthbar: ProgressBar = $"../CanvasLayer/healthbar"
@onready var staminabar: ProgressBar = $"../CanvasLayer/staminabar"
@onready var timer: Timer = $Timer
@onready var enemy: Node2D = $"."
@onready var animation_player: AnimationPlayer = $AnimatedSprite2D/cheer/AnimationPlayer


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var is_alive = true
var health = 100
var stamina = 100
var current_dir = "none"
var player_current_attack = "none"
var can_attack = true

var enemy_inattack_range = false
var enemy_attack_cooldown = true

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var max_health := 100
func _physics_process(delta: float) -> void:
	update_health()
	update_stamina()
	player_animation(delta)
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("attack") and is_on_floor():
		animation_player.play("cheering")
		
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		if stamina > 0:
			velocity.y = JUMP_VELOCITY 
			stamina -= 10
			timer.start()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if direction > 0:
		current_dir = "right"
	elif direction < 0:
		current_dir = "left"
	else:
		current_dir = "none"
	move_and_slide()
	
func update_health():
	healthbar.value = health
	
func update_stamina():
	staminabar.value = stamina

func player_animation(delta):
	if Global.player_current_attack == false:
		if not is_alive:
			animated_sprite_2d.rotate(15*delta)
			animated_sprite_2d.play("dead")
		else:
			if current_dir == "none":
				animated_sprite_2d.play("idle")
			if current_dir == "right":
				animated_sprite_2d.play("walk")
				animated_sprite_2d.flip_h = true
				animation_player.play("flip_right")
			elif current_dir == "left":
				current_dir = "left"
				animated_sprite_2d.play("walk")
				animated_sprite_2d.flip_h = false
				animation_player.play("flip_left")
		
func _on_timer_timeout() -> void:
	if stamina < 100:
		stamina += 5
	print('regen stamina')

func _on_player_hitbox_body_entered(body: Node2D) -> void:
	print('hitbox entered')
	if body.is_in_group("enemy"):
		print("this is an enemy...")

func _on_player_hitbox_body_exited(body: Node2D) -> void:
	print('hitbox exit')
	if body.is_in_group("enemy"):
		print("bye bye enemy...")
		


func _on_cheer_hit_body_entered(body: Node2D) -> void:
	print('cheer hitbox entered')
	if body.is_in_group("enemy"):
		if body.health < 10:
			body.health = 0
			var randnum = randi_range(-10000, -5000)
			print(randnum)
			Engine.time_scale = 0.8
			body.velocity.y = randnum
			body.queue_free()
		else:
			print("I cheered at an enemy")
			body.health -= 10
