extends CharacterBody3D

var _direction := Vector3.ZERO
var _current_state: Enums.ENTITY_STATE_MACHINE = (
	Enums.ENTITY_STATE_MACHINE.IDLE
)

@onready var movement: MovementComponent = %MovementComponent


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()
