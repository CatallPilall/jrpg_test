extends act

@export var scene_path : PackedScene

func perform_act():
	switch_scene()

func switch_scene():
	var new_scene : Node2D = scene_path.instantiate()
	get_tree().change_scene_to_node.call_deferred(new_scene)

func unit_test():
	ConsoleLog.WARNING("change scene is untested legacy code")

func pause_act(pause : bool):
	pass
