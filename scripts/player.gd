extends CharacterBody2D

class_name player

@export var animated_sprite : AnimatedSprite2D

enum enum_player_direction {NONE,DOWN,UP,LEFT,RIGHT}
@export var player_direction : enum_player_direction

@export var ray_cast : RayCast2D

@export var speed : int = 50

func _ready() -> void:
	#player_direction = enum_player_direction.NONE
	#animated_sprite.play("idle_down")
	match player_direction:
		1:
			ray_cast.rotation_degrees = 0
		2:
			ray_cast.rotation_degrees = 180
		3:
			ray_cast.rotation_degrees = 90
		4:
			ray_cast.rotation_degrees = 270

func _physics_process(delta: float) -> void:
	var input_dir : Vector2 = Input.get_vector("move_left","move_right","move_up","move_down")
	
	set_player_direction_and_animate(input_dir)
	
	velocity = input_dir * speed
	
	move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		var actor_behind_collision : actor = ray_cast.get_collider()
		
		if actor_behind_collision:
			actor_behind_collision.interaction()
		

func set_player_direction_and_animate(input_dir : Vector2):
	var last_player_direction : enum_player_direction = player_direction
	
	if input_dir[0] > 0 :
		player_direction = enum_player_direction.RIGHT
		animate_walking(last_player_direction)
	elif input_dir[0] < 0:
		player_direction = enum_player_direction.LEFT
		animate_walking(last_player_direction)
	elif input_dir[1] < 0 :
		player_direction = enum_player_direction.UP
		animate_walking(last_player_direction)
	elif input_dir[1] > 0 :
		player_direction = enum_player_direction.DOWN
		animate_walking(last_player_direction)
	else:
		animate_idling()
	

func animate_walking(last_player_direction : enum_player_direction):
	if last_player_direction != player_direction:
		match player_direction:
			1:
				animated_sprite.play("walk_down")
				ray_cast.rotation_degrees = 0
			2:
				animated_sprite.play("walk_up")
				ray_cast.rotation_degrees = 180
			3:
				animated_sprite.play("walk_left")
				ray_cast.rotation_degrees = 90
			4:
				animated_sprite.play("walk_right")
				ray_cast.rotation_degrees = 270

func animate_idling():
	match player_direction:
			1:
				animated_sprite.play("idle_down")
			2:
				animated_sprite.play("idle_up")
			3:
				animated_sprite.play("idle_left")
			4:
				animated_sprite.play("idle_right")
	
	player_direction = enum_player_direction.NONE
