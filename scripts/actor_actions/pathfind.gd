extends act

class_name pathfind

@export var parent_level : level

@export var acting_actor : actor

func perform_act():
	acting_actor.connect_velocity_computed(true)
	parent_level.add_new_agent(acting_actor)
	acting_actor.nav_agent.set_avoidance_mask_value(1,true)
	acting_actor.nav_agent.target_position = global_position
	EventBus.connect_function_with_signal(self,_actor_reached_destination,EventBus.actor_reached_destination)


func _actor_reached_destination(actor_reached : actor):
	if actor_reached == acting_actor:
		acting_actor.connect_velocity_computed(false)
		EventBus.disconnect_function_from_signal(self,_actor_reached_destination,EventBus.actor_reached_destination)
		EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if !parent_level:
		ConsoleLog.ERROR("pathfind has no level attached")
	
	if !acting_actor:
		ConsoleLog.ERROR("pathfind has no actor attached")

func pause_act(pause : bool):
	if pause:
		acting_actor.connect_velocity_computed(false)
	else:
		acting_actor.connect_velocity_computed(true)
