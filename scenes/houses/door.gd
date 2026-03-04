extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var interactable_component: InteractableComponent = $InteractableComponents

func _ready() -> void:
	# Setups functions to be called when the player enters the interaction region or leaves it
	interactable_component.interactable_activated.connect(on_interactable_activated)
	interactable_component.interactable_deactivated.connect(on_interactable_deactivated)
	collision_layer = 1

func on_interactable_activated() -> void:
	# Door opens, set collision layer to same as player to allow pass through
	animated_sprite_2d.play("open_door")
	collision_layer = 2
	
func on_interactable_deactivated() -> void:
	# Door closes, collision layer reverted to ground / walls to prevent pass through
	animated_sprite_2d.play("close_door")
	collision_layer = 1
