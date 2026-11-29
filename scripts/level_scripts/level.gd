extends Node2D

class_name level

@export var npcs : Array[actor]

func disable_npcs():
	for npc in npcs:
		ActorProcessor.remove_agent(npc)
