extends act

@export var scene_path : PackedScene

@export var current_level : level

func perform_act():
	switch_scene()

func switch_scene():
	current_level.disable_npcs()
	var new_scene : Node2D = scene_path.instantiate()
	get_tree().change_scene_to_node.call_deferred(new_scene)
