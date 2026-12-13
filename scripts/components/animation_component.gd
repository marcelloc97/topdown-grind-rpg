extends Node
class_name AnimationComponent

const ROTATION_SPEED: float = 15.0

@export var animation_tree: AnimationTree
@export var sprite: Sprite2D

@onready var character: CharacterBody3D = owner

func update(direction: float):
	# var current_speed := abs(character.velocity.x) as float

	# Orientação do Sprite
	# if direction != 0 and character._current_state != Enums.ENTITY_STATE_MACHINE.SKIDDING:
	# 	sprite.flip_h = (direction < 0)
	# elif character.velocity.x != 0:
	# 	sprite.flip_h = (character.velocity.x < 0)

	# var target_angle: float = 0.0
	# if character.is_on_ramp():
	# 	var floor_normal := character.get_floor_normal()
	# 	target_angle = Vector2.UP.angle_to(floor_normal)
	# else:
	# 	target_angle = 0.0
	
	# character.rotation = lerp_angle(character.rotation, target_angle, ROTATION_SPEED * get_physics_process_delta_time())

	var cs: Enums.ENTITY_STATE_MACHINE = character._current_state
	animation_tree.set("parameters/conditions/idle", cs == Enums.ENTITY_STATE_MACHINE.IDLE)
	animation_tree.set("parameters/conditions/moving", cs == Enums.ENTITY_STATE_MACHINE.WALKING)
	# animation_tree.set("parameters/conditions/jumping", cs == Enums.ENTITY_STATE_MACHINE.JUMPING)
	# animation_tree.set("parameters/conditions/falling", cs == Enums.ENTITY_STATE_MACHINE.FALLING)
	# animation_tree.set("parameters/conditions/skidding", cs == Enums.ENTITY_STATE_MACHINE.SKIDDING)

	# Envia os dados para a BlendTree interna do Godot
	# if character.is_on_floor() and current_speed > 10:
	# 	animation_tree.set("parameters/Movement/Move/blend_position", current_speed)
	# 	animation_tree.set("parameters/Movement/TimeScale/scale", min(current_speed * get_scale_by_speed(current_speed), 4))

func get_scale_by_speed(speed: float) -> float:
	if speed > 900: return 0.003
	elif speed > 300: return 0.005
	elif speed > 200: return 0.007
	return 0.01
