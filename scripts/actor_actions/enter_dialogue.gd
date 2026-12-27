extends act

@export var dialogic_timeline : String

func perform_act():
	
	if Dialogic.current_timeline != null:
		ConsoleLog.WARNING("a second dialogic timeline attempted to start")
		parent_routine.advance_routine.emit()
		return
	
	Dialogic.timeline_ended.connect(_dialog_ended)
	Dialogic.start(dialogic_timeline)

func _dialog_ended():
	Dialogic.timeline_ended.disconnect(_dialog_ended)
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if dialogic_timeline.is_empty():
		ConsoleLog.ERROR("dialogic_timeline cannot be an empty String")

func pause_act(pause : bool):
	pass
