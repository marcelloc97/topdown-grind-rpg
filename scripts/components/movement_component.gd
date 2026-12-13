class_name MovementComponent extends Node

var _camera_angle: float

@export var max_speed: float = 40.0
@export var acceleration: float = 10.0
@export var deceleration: float = 30.0
@export var friction: float = 20.0

# The character to calculate movement logic
@onready var character: CharacterBody3D = owner


func _on_camera_rotated(angle: float):
	_camera_angle = angle


func _ready():
	character.floor_constant_speed = true
	character.max_slides = 6
	character.floor_max_angle = deg_to_rad(60.0)
	character.floor_snap_length = 12.0

	EventBus.camera_rotated.connect(_on_camera_rotated)

func handle_gravity():
	if not character.is_on_floor():
		character.velocity += (
			character.get_gravity() * get_physics_process_delta_time()
		)

func handle_movement(
	direction: Vector3,
	_current_state: Enums.ENTITY_STATE_MACHINE
) -> Enums.ENTITY_STATE_MACHINE:
	var delta = get_physics_process_delta_time()
	# var is_not_dogding = current_state != Enums.ENTITY_STATE_MACHINE.DODGING
	var new_direction := direction.rotated(Vector3.UP, _camera_angle)
	var is_moving = sign(new_direction.x) != 0 or sign(new_direction.z) != 0

	if is_moving:
		character.velocity.x = (
			max_speed * new_direction.normalized().x * acceleration * delta
		)

		character.velocity.z = (
			max_speed * new_direction.normalized().z * acceleration * delta
		)

		return Enums.ENTITY_STATE_MACHINE.WALKING
	else:
		character.velocity.x = move_toward(
			character.velocity.x, 0, friction * delta
		)

		character.velocity.z = move_toward(
			character.velocity.z, 0, friction * delta
		)

		return Enums.ENTITY_STATE_MACHINE.IDLE
		# character.velocity.x += new_direction.normalized().x * deceleration * delta
		# character.velocity.z += new_direction.normalized().z * deceleration * delta
	
	# return current_state

