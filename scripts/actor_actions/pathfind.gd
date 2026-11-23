extends act

class_name pathfind

func perform_act():
	acting_actor.nav_agent.set_avoidance_mask_value(1,true)
	acting_actor.nav_agent.target_position = position
	EventBus.connect_function_with_signal(self,_actor_reached_destination,EventBus.actor_reached_destination)


func _actor_reached_destination(actor_reached : actor):
	if actor_reached == acting_actor:
		EventBus.disconnect_function_from_signal(self,_actor_reached_destination,EventBus.actor_reached_destination)
		parent_routine.advance_routine()
