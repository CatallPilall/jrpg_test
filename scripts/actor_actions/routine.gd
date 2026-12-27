extends Node

class_name routine


@export var loop : bool
@export var resetting : bool

@export var acts : Array[act]
var current_act : int = -1

func _ready() -> void:
	EventBus.connect_function_with_signal(self,_advance_routine,EventBus.advance_routine)
	EventBus.connect_function_with_signal(self,_pause_routine,EventBus.pause_routine)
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

func _advance_routine(routine_to_advance : routine):
	if routine_to_advance == self:
		current_act = current_act +1
		play_act()

func _pause_routine(routine_to_pause : routine ,pause : bool):
	if routine_to_pause == self:
		if current_act >= acts.size():
			return
		
		var playing_act : act = acts[current_act]
		playing_act.pause_act(pause)

func unit_test():
	if acts.is_empty():
		ConsoleLog.WARNING("routine has no acts")
	
	if loop and resetting:
		ConsoleLog.WARNING("routine is looping and resetting")
