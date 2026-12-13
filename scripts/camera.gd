extends Node3D

const REVEAL_SPEED = 1.2

var _prev_mouse_pos := Vector2.ZERO
var invert_x: bool = false
var invert_y: bool = false

@export var target: CharacterBody3D

@export_group("Sensibility", "sensibility_")
@export_range(0.05, 2.0) var sensibility_horizontal := 0.8
@export_range(0.05, 2.0) var sensibility_vertical := 0.4

@export_group("Zoom")
@export_range(4.0, 60.0) var zoom_distance := 15.0
@export_range(4.0, 60.0) var min_zoom_distance := 4.0
@export_range(4.0, 60.0) var max_zoom_distance := 30.0
@export var zoom_smoothness := true
@export_range(1.0, 4.0) var zoom_smooth_speed := 2.5

@onready var spring_arm: SpringArm3D = $SpringArm3D
@onready var camera: Camera3D = $SpringArm3D/Camera3D
@onready var raycast: RayCast3D = $SpringArm3D/Camera3D/RayCast3D 


func _ready():
	assert(not target == null)

func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			var mouse_x = event.relative.x if invert_x else -event.relative.x
			var mouse_y = event.relative.y if invert_y else -event.relative.y

			rotate_y(deg_to_rad(mouse_x * sensibility_horizontal))
			spring_arm.rotate_x(deg_to_rad(mouse_y * sensibility_vertical))

			spring_arm.rotation.x = clamp(
				spring_arm.rotation.x,
				deg_to_rad(-74.0),
				deg_to_rad(20.0)
			)

			EventBus.camera_rotated.emit(rotation.y)

	if event is InputEventMouseButton and event.button_index == MouseButton.MOUSE_BUTTON_RIGHT:
		if event.pressed:
			_prev_mouse_pos = get_viewport().get_mouse_position()
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		elif event.is_released():
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			call_deferred("_restore_mouse_position", _prev_mouse_pos)
	
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_UP:
			zoom_distance -= 1
			zoom_distance = clamp(zoom_distance, min_zoom_distance, max_zoom_distance)
		elif event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_DOWN:
			zoom_distance += 1
			zoom_distance = clamp(zoom_distance, min_zoom_distance, max_zoom_distance)


func _process(delta: float) -> void:
	if spring_arm.spring_length != zoom_distance:
		if zoom_smoothness:
			spring_arm.spring_length = lerp(
				spring_arm.spring_length,
				zoom_distance,
				zoom_smooth_speed * delta
			)
		else:
			spring_arm.spring_length = zoom_distance

func _physics_process(_delta: float):
	var pos = global_position
	pos = target.global_position
	
	global_position = pos


	# update reveal player behind "object?" shader
	# var reveal_hole_radius: float = (
	# 	RenderingServer.global_shader_parameter_get("reveal_hole_radius") as float
	# )

	# if not camera.is_position_behind(target.global_position):
	# 	# * Share player screen position
	# 	var viewport_size = get_viewport().get_visible_rect().size
	# 	var screen_player_position: Vector2 = camera.unproject_position(
	# 		target.global_position + Vector3(0, 1.0, 0)
	# 	)

	# 	RenderingServer.global_shader_parameter_set(
	# 		"screen_player_position",
	# 		screen_player_position / viewport_size
	# 	)

	# 	# * Update the reveal radius
	# 	reveal_hole_radius = lerp(reveal_hole_radius, 100, REVEAL_SPEED * delta)
	# 	RenderingServer.global_shader_parameter_set(
	# 		"reveal_hole_radius", reveal_hole_radius
	# 	)
	# else:
	# 	reveal_hole_radius = lerp(reveal_hole_radius, 0, REVEAL_SPEED * delta)
	# 	RenderingServer.global_shader_parameter_set(
	# 		"reveal_hole_radius", reveal_hole_radius
	# 	)


func _restore_mouse_position(pos: Vector2):
	get_viewport().warp_mouse(pos)
