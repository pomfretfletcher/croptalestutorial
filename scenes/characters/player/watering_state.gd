extends NodeState

@export var player: Player
@export var animated_sprite_2d: AnimatedSprite2D
@export var hit_component_collision_shape: CollisionShape2D

func _ready() -> void:
	# Hit component does not need to be active at game start
	hit_component_collision_shape.disabled = true
	hit_component_collision_shape.position = Vector2.ZERO
	
func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	pass


func _on_next_transitions() -> void:
	# If animation finished playing, return to idle
	if !animated_sprite_2d.is_playing():
		transition.emit("Idle")
	

func _on_enter() -> void:
	# Decide watering direction based on current direction
	# Decide the position where the hit component collider will be based on current direction, 
	# this is what collides with objects
	if player.player_direction == Vector2.LEFT:
		animated_sprite_2d.play("watering_left")
		hit_component_collision_shape.position = Vector2(-21, 0)
	elif player.player_direction == Vector2.RIGHT:
		animated_sprite_2d.play("watering_right")
		hit_component_collision_shape.position = Vector2(21, 0)
	elif player.player_direction == Vector2.UP:
		animated_sprite_2d.play("watering_back")
		hit_component_collision_shape.position = Vector2(0, -21)
	elif player.player_direction == Vector2.DOWN:
		animated_sprite_2d.play("watering_front")
		hit_component_collision_shape.position = Vector2(0, 7)

	hit_component_collision_shape.disabled = false

func _on_exit() -> void:
	# Disables hit component and resets position
	hit_component_collision_shape.disabled = true
	hit_component_collision_shape.position = Vector2.ZERO
