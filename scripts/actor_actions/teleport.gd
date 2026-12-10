extends act

@export var affected_player : player
@export var acting_actor : actor

@export var teleport_to_new_poi : poi

func perform_act():
	teleport_target()
	teleport_camera()
	parent_routine.advance_routine.emit()

func teleport_target():
	if affected_player:
		affected_player.position = global_position
	else:
		#ConsoleLog.DEBUG("attempt to teleport actor to: "+ str(position))
		acting_actor.position = global_position

func teleport_camera():
	if teleport_to_new_poi:
		teleport_to_new_poi.set_camera_limits()

func unit_test():
	if !affected_player and !acting_actor:
		ConsoleLog.WARNING("teleport has no one to teleport")
