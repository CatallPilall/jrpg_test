extends act

@export var animation_name : String
@export var animated_sprite : AnimatedSprite2D

func perform_act():
	play_animation()

func play_animation():
	animated_sprite.play(animation_name)
	animated_sprite.connect("animation_looped",_animation_looped)
	animated_sprite.connect("animation_finished",_animation_finished)

func _animation_finished():
	animated_sprite.disconnect("animation_finished",_animation_finished)
	EventBus.advance_routine.emit(parent_routine)

func _animation_looped():
	animated_sprite.disconnect("animation_looped",_animation_looped)
	ConsoleLog.WARNING("animation in play_animation is set to looping")
	animated_sprite.stop()
	EventBus.advance_routine.emit(parent_routine)

func unit_test():
	if !animation_name:
		ConsoleLog.ERROR("play animation has no animation to play")
	
	if !animated_sprite:
		ConsoleLog.ERROR("play animation has no animated sprite attached")

func pause_act(pause : bool):
	pass
