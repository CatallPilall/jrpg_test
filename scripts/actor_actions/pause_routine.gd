extends act

@export var routine_to_pause : routine
@export var pause_routine : bool

func perform_act():
	EventBus.pause_routine.emit(routine_to_pause,pause_routine)
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if !routine_to_pause:
		ConsoleLog.WARNING("routine to pause not specified")

func pause_act(pause : bool):
	pass
