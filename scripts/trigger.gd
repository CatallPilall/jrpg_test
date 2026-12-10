extends Area2D

@export var triggered_routine : routine
@export var player_trigger : bool
@export var actor_trigger : bool

func _ready() -> void:
	unit_test()

func _on_body_entered(body: Node2D) -> void:
	
	ConsoleLog.MESSAGE(str(body) + " entered trigger")
	
	if player_trigger and body is player:
		triggered_routine.advance_routine.emit()
	if actor_trigger and body is actor:
		triggered_routine.advance_routine.emit()

func unit_test():
	if !triggered_routine:
		ConsoleLog.WARNING("no routine is attached to trigger")
	
	if !player_trigger and !actor_trigger:
		ConsoleLog.WARNING("trigger is not listening to actors or player")
