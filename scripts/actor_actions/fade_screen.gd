extends act

@export var fade_screen_in : bool

@export var fade_duration : float = 0.5

@export var fade_rectangle : ColorRect

func perform_act():
	var tween : Tween = get_tree().create_tween()
	tween.finished.connect(_tween_finished)
	fade_screen(tween)

func fade_screen(tween : Tween):
	
	if fade_screen_in:
		tween.tween_property(fade_rectangle,"color",Color.TRANSPARENT, fade_duration)
	else:
		tween.tween_property(fade_rectangle,"color",Color.BLACK, fade_duration)

func _tween_finished():
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if !fade_rectangle:
		ConsoleLog.ERROR("no fade rectangle provided")

func pause_act(pause : bool):
	pass
