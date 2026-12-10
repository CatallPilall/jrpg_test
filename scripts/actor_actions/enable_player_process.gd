extends act

@export var affected_player : player
@export var enable : bool

func perform_act():
	enable_player_process()

func enable_player_process():
	affected_player.set_physics_process(enable)
	parent_routine.advance_routine.emit()

func unit_test():
	if !affected_player:
		ConsoleLog.ERROR("enable player process has no player to process")
