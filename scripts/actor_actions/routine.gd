extends Node

class_name routine

@export var loop : bool

@export var acts : Array[act]
var current_act : int = 0
var advancement : int = 0

func advance_routine():
	if loop:
		current_act = advancement % acts.size()
	else:
		current_act = advancement
	
	if current_act >= acts.size():
		return
	
	advancement = advancement + 1
	var new_act = acts[current_act]
	new_act.perform_act()
