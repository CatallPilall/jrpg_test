@abstract extends Node2D

class_name act

func _ready() -> void:
	if !parent_routine:
		ConsoleLog.WARNING("act belongs to no routine")
	unit_test()

@export var parent_routine : routine

@abstract func perform_act()

@abstract func unit_test()

@abstract func pause_act(pause : bool)
