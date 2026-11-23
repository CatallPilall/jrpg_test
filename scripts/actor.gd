extends AnimatableBody2D

class_name actor

@export var animated_sprite : AnimatedSprite2D

@export var static_ideling : bool

@export var one_time_actor : bool
var interactable : bool = true

enum enum_look_direction {NONE,DOWN,UP,LEFT,RIGHT}
@export var look_direction : enum_look_direction

@export var idle_actor_routine : routine
@export var interaction_routine : routine

@export var nav_agent : NavigationAgent2D
@export var move_speed : float = 50.0

func _ready() -> void:
	if nav_agent:
		nav_agent.velocity_computed.connect(_on_velocity_computed)
		ActorProcessor.add_new_agent(self)
	
	if static_ideling:
		if nav_agent:
			nav_agent.set_avoidance_mask_value(1,false)
		animate_idling()
	
	if idle_actor_routine:
		idle_actor_routine.advance_routine()

func interaction():
	if interactable:
		ConsoleLog.MESSAGE("Interaction started with " + str(self))
		
		if one_time_actor:
			interactable = false
		
		if interaction_routine:
			interaction_routine.advance_routine()

func _on_velocity_computed(safe_velocity : Vector2):
	set_npc_direction_and_animate(safe_velocity)
	position = position + safe_velocity * get_physics_process_delta_time()

func set_npc_direction_and_animate(input_dir : Vector2):
	var last_look_direction : enum_look_direction = look_direction
	
	if input_dir[0] > 0 :
		look_direction = enum_look_direction.RIGHT
		animate_walking(last_look_direction)
	elif input_dir[0] < 0:
		look_direction = enum_look_direction.LEFT
		animate_walking(last_look_direction)
	elif input_dir[1] < 0 :
		look_direction = enum_look_direction.UP
		animate_walking(last_look_direction)
	elif input_dir[1] > 0 :
		look_direction = enum_look_direction.DOWN
		animate_walking(last_look_direction)

func animate_walking(last_look_direction : enum_look_direction):
	if last_look_direction != look_direction:
		match look_direction:
			1:
				animated_sprite.play("walk_down")
			2:
				animated_sprite.play("walk_up")
			3:
				animated_sprite.play("walk_left")
			4:
				animated_sprite.play("walk_right")

func animate_idling():
	match look_direction:
			1:
				animated_sprite.play("idle_down")
			2:
				animated_sprite.play("idle_up")
			3:
				animated_sprite.play("idle_left")
			4:
				animated_sprite.play("idle_right")
	
	look_direction = enum_look_direction.NONE
