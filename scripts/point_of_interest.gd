extends Node2D

class_name poi

@export var top_left_corner : Marker2D
@export var bottom_right_corner : Marker2D

@export var player_camera : Camera2D

func _ready() -> void:
	unit_test()

func set_camera_limits():
	player_camera.limit_top = int(top_left_corner.position.y)
	player_camera.limit_left = int(top_left_corner.position.x)
	player_camera.limit_bottom = int(bottom_right_corner.position.y)
	player_camera.limit_right = int(bottom_right_corner.position.x)

func unit_test():
	if !top_left_corner:
		ConsoleLog.ERROR("top_left_corner of poi not set")
	if !bottom_right_corner:
		ConsoleLog.ERROR("bottom_right_corner of poi not set")
	if !player_camera:
		ConsoleLog.ERROR("player_camera not attached to poi")
