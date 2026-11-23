extends act

@onready var timer: Timer = $Timer
@export var duration : float
@export var wait_look_direction : actor.enum_look_direction

func perform_act():
	start_timer()

func start_timer():
	timer.wait_time = duration
	acting_actor.nav_agent.set_avoidance_mask_value(1,false)
	acting_actor.look_direction = wait_look_direction
	acting_actor.animate_idling()
	timer.start()


func _on_timer_timeout() -> void:
	parent_routine.advance_routine()
