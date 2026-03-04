extends NodeState

@export var character: NonPlayableCharacter
@export var animated_sprite_2d: AnimatedSprite2D
@export var navigation_agent_2d: NavigationAgent2D
@export var min_speed: float = 5.0
@export var max_speed: float = 10.0

var speed: float

func _ready() -> void:
	navigation_agent_2d.velocity_computed.connect(on_safe_velocity_computed)
	
	# Call character setup after current frame
	call_deferred("character_setup")

func character_setup() -> void:
	# Wait for a random amount of time to decide where to travel to
	await get_tree().create_timer(randf_range(0.1, 0.5)).timeout
	
	# Set the navigation area
	set_movement_target()
	
func set_movement_target() -> void:
	# Randomly choose a point within the navigation area to move to
	var target_position: Vector2 = NavigationServer2D.map_get_random_point(navigation_agent_2d.get_navigation_map(), navigation_agent_2d.navigation_layers, false)
	navigation_agent_2d.target_position = target_position
	
	# Decide speed randomly
	speed = randf_range(min_speed, max_speed)
	
func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	# If reached previous target, decide a new point to move to
	if navigation_agent_2d.is_navigation_finished():
		character.current_walk_cycle += 1
		set_movement_target()
		return
		
	# Decide the direction the character must move towards to reach decided upon target point
	var target_position: Vector2 = navigation_agent_2d.get_next_path_position()
	var target_direction: Vector2 = character.global_position.direction_to(target_position)
	
	# Decide velocity based on direction and speed
	var velocity: Vector2 = target_direction * speed
	
	# Flip sprite if needed
	animated_sprite_2d.flip_h = velocity.x < 0
	
	# Move character towards point with calculated velocity
	if navigation_agent_2d.avoidance_enabled:
		navigation_agent_2d.velocity = velocity
	else:
		character.velocity = velocity
		character.move_and_slide()

func on_safe_velocity_computed(safe_velocity: Vector2) -> void:
	animated_sprite_2d.flip_h = safe_velocity.x < 0
	character.velocity = safe_velocity
	character.move_and_slide()
	
func _on_next_transitions() -> void:
	# If completed enough walk cycles, transition to idle
	if character.current_walk_cycle == character.walk_cycles:
		transition.emit("Idle")
		character.current_walk_cycle = 0
		character.velocity = Vector2.ZERO


func _on_enter() -> void:
	animated_sprite_2d.play("walk")

func _on_exit() -> void:
	animated_sprite_2d.stop()
