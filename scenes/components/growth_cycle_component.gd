class_name GrowthCycleComponent
extends Node

@export var current_growth_state: DataTypes.GrowthState = DataTypes.GrowthState.Germination
@export_range(5, 365) var days_until_harvest: int = 7

signal crop_maturity
signal crop_harvesting

var is_watered: bool = false
var starting_day: int
var current_day: int

func _ready() -> void:
	DayAndNightCycleManager.time_tick_day.connect(on_time_tick_day)
	

func on_time_tick_day(day: int) -> void:
	if is_watered:
		if starting_day == 0:
			starting_day = day
		
		growth_states(starting_day, day)
		harvest_state(starting_day, day)

func growth_states(starting_day: int, current_day: int) -> void:
	# If matured, don't do anything
	if current_growth_state == DataTypes.GrowthState.Maturity:
		return
	
	# Amount of states plant must go through to maturity
	var num_states = 5
	
	# Calculate how many days been growing, finds the state associated with that, and sets 
	# internal variable to that value
	var growth_days_passed = (current_day - starting_day) % num_states
	var state_index = growth_days_passed % num_states + 1
	current_growth_state = state_index
	
	# Get the name of the state currently in and print it
	var name = DataTypes.GrowthState.keys()[current_growth_state]
	print("Current Growth State: " + name + " State Index: " + str(state_index))
	
	# If reached maturity, emit signal
	if current_growth_state == DataTypes.GrowthState.Maturity:
		crop_maturity.emit()

func harvest_state(starting_day: int, current_day: int) -> void:
	# If in harvesting state, don't continue
	if current_growth_state == DataTypes.GrowthState.Harvesting:
		return
	
	# Calculate how many days been growing
	var days_passed = (current_day - starting_day) % days_until_harvest
	
	# If grown a suitable number of days, go to harvesting state
	if days_passed == days_until_harvest - 1:
		current_growth_state = DataTypes.GrowthState.Harvesting
		crop_harvesting.emit()
	
func get_current_growth_state() -> DataTypes.GrowthState:
	return current_growth_state
