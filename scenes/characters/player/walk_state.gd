extends NodeState

@export var player: Player
@export var animated_sprite_2d: AnimatedSprite2D
@export var speed: int = 50

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	# Read player input
	var direction: Vector2 = GameInputEvents.movement_input()
	
	# Decide animation based on input
	if direction == Vector2.LEFT:
		animated_sprite_2d.play("walk_left")
	elif direction == Vector2.RIGHT:
		animated_sprite_2d.play("walk_right")
	elif direction == Vector2.UP:
		animated_sprite_2d.play("walk_back")
	elif direction == Vector2.DOWN:
		animated_sprite_2d.play("walk_front")

	# Store player's direction - keep orientation on changing states
	if direction != Vector2.ZERO:
		player.player_direction = direction
	
	# Apply velocity / movement
	player.velocity = direction * speed
	player.move_and_slide()
	

func _on_next_transitions() -> void:
	# Read player input
	GameInputEvents.movement_input()
	
	# If not moving, change back to idle
	if !GameInputEvents.is_movement_input():
		transition.emit("Idle")


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	# Stop animation upon changing state
	animated_sprite_2d.stop()
