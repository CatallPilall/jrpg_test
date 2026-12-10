extends Node

class_name routine

signal advance_routine

@export var loop : bool
@export var resetting : bool

@export var acts : Array[act]
var current_act : int = -1

func _ready() -> void:
	advance_routine.connect(_advance_routine)
	unit_test()

func play_act():
	if loop:
		current_act = current_act % acts.size()
	
	if current_act >= acts.size():
		if resetting:
			current_act = -1
			return
		else:
			return
	
	var new_act = acts[current_act]
	new_act.perform_act()

func _advance_routine():
	current_act = current_act +1
	play_act()

func unit_test():
	if acts.is_empty():
		ConsoleLog.WARNING("routine has no acts")
	
	if loop and resetting:
		ConsoleLog.WARNING("routine is looping and resetting")
