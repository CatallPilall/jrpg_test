extends act

@export var animation_name : String
@export var animated_sprite : AnimatedSprite2D

func perform_act():
	play_animation()

func play_animation():
	animated_sprite.play(animation_name)
	animated_sprite.connect("animation_finished",_animation_finished)

func _animation_finished():
	animated_sprite.disconnect("animation_finished",_animation_finished)
	parent_routine.advance_routine.emit()

func unit_test():
	if !animation_name:
		ConsoleLog.ERROR("play animation has no animation to play")
	
	if !animated_sprite:
		ConsoleLog.ERROR("play animation has no animated sprite attached")
