class_name InputComponent extends Node


@export var up_axis: StringName
@export var right_axis: StringName
@export var down_axis: StringName
@export var left_axis: StringName

@export var dodge_button: StringName


func get_horizontal_direction() -> float:
	return Input.get_axis(left_axis, right_axis)

func get_vertical_direction() -> float:
	return Input.get_axis(up_axis, down_axis)

func is_jump_just_pressed() -> bool:
	return Input.is_action_just_pressed(dodge_button)
