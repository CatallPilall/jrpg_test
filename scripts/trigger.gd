extends Area2D

@export var triggered_routine : routine


func _on_body_entered(body: Node2D) -> void:
	triggered_routine.advance_routine()
