class_name Player extends CharacterBody3D


var _direction: Vector3
var _current_state: Enums.ENTITY_STATE_MACHINE = (
	Enums.ENTITY_STATE_MACHINE.IDLE
)

@onready var input: InputComponent = %InputComponent
@onready var movement: MovementComponent = %MovementComponent
@onready var stats: StatsComponent = %StatsComponent
@onready var attack_range: RangeComponent = %AttackRange


func _on_enemy_detected(body: Node3D):
	if body is CharacterBody3D and body.is_in_group("enemy"):
		# TODO: make the player attack this enemy
		pass


func _ready() -> void:
	attack_range.body_entered.connect(_on_enemy_detected)

func _physics_process(_delta: float):
	_direction = Vector3(
		input.get_horizontal_direction(),
		0.0,
		input.get_vertical_direction()
	)

	if not is_on_floor():
		movement.handle_gravity()

	_current_state = movement.handle_movement(_direction, _current_state)

	move_and_slide()
