extends act

@export var acting_actor : actor

func perform_act():
	remove_actor_from_scene()

func remove_actor_from_scene():
	EventBus.connect_function_with_signal(self,_actor_is_safe_for_deletion,EventBus.actor_is_safe_for_deletion)

func _actor_is_safe_for_deletion(actor_to_delete : actor):
	if actor_to_delete == acting_actor:
		acting_actor.queue_free()

func unit_test():
	ConsoleLog.WARNING("remove actor from scene is untested legacy code")

func pause_act(pause : bool):
	pass
