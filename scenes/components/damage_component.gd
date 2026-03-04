class_name DamageComponent
extends Node2D

@export var max_damage = 1
@export var current_damage = 0

signal max_damaged_reached

func apply_damage(damage: int) -> void:
	# Increase amount of damage by recieved int, limiting it to between 0 and max amount of damage 
	# object can sustain
	current_damage = clamp(current_damage + damage, 0, max_damage)
	
	# If reached max sustainable damage, call said function
	if current_damage == max_damage:
		max_damaged_reached.emit()
