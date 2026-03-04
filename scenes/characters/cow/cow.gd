extends NonPlayableCharacter

func _ready() -> void:
	# Randomly decides how many walk cycles will be completed before going from walk to idle for the NPC
	walk_cycles = randi_range(min_walk_cycle, max_walk_cycle)
