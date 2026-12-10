extends Node2D

class_name level

@export var starting_poi : poi

var agent_array : Array[actor]
var agents_up_for_removal : Array[actor]

func _ready() -> void:
	starting_poi.set_camera_limits()

func _physics_process(delta: float) -> void:
	if !agents_up_for_removal.is_empty():
		for agent in agents_up_for_removal:
			agent_array.erase(agent)
			EventBus.actor_is_safe_for_deletion.emit(agent)
		agents_up_for_removal.clear()
	
	for agent in agent_array:
		var navigation_agent : NavigationAgent2D = agent.nav_agent
		if !navigation_agent.is_target_reached():
			var next_path_position: Vector2 = navigation_agent.get_next_path_position()
			var new_velocity: Vector2 = (agent.global_position.direction_to(next_path_position) * agent.move_speed)
			navigation_agent.velocity = new_velocity
		else:
			remove_agent(agent)
			EventBus.actor_reached_destination.emit(agent)

func add_new_agent(agent : actor):
	agent_array.append(agent)

func remove_agent(agent : actor):
	agents_up_for_removal.append(agent)
