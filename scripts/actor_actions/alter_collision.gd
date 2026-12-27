extends act

@export var disabled_collision : bool
@export var nav_agent_avoidance : bool
@export var collision_shape : CollisionShape2D
@export var nav_agent : NavigationAgent2D

func perform_act():
	disable_collision()

func disable_collision():
	ConsoleLog.DEBUG("disable collision called")
	collision_shape.set_deferred("disabled",disabled_collision)
	ConsoleLog.DEBUG("collision set to: " + str(disabled_collision))
	nav_agent.set_avoidance_mask_value(1,nav_agent_avoidance)
	nav_agent.set_avoidance_layer_value(1,nav_agent_avoidance)
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	ConsoleLog.WARNING("alter collision is untested legacy code")

func pause_act(pause : bool):
	pass
