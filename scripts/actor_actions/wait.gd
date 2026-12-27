extends act

@onready var timer: Timer = $Timer
@export var acting_actor : actor
@export var duration : float
@export var wait_look_direction : actor.enum_look_direction

var remaining_duration : float

func perform_act():
	start_timer()

func start_timer():
	timer.wait_time = duration
	acting_actor.nav_agent.set_avoidance_mask_value(1,false)
	acting_actor.look_direction = wait_look_direction
	acting_actor.animate_idling()
	timer.start()


func _on_timer_timeout() -> void:
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if !acting_actor:
		ConsoleLog.ERROR("wait has no actor attached")
	
	if duration < 0.1:
		ConsoleLog.WARNING("wait duration below 0.1")
	
	if wait_look_direction == actor.enum_look_direction.NONE:
		ConsoleLog.WARNING("wait has no look direction set")

func pause_act(pause : bool):
	if pause:
		timer.stop()
		remaining_duration = timer.time_left
	else:
		timer.start(remaining_duration)
