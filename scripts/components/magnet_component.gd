class_name MagnetComponent extends Node3D

signal item_collected(item: Node3D)

var _items_in_range: Array[Node3D] = []

@export var range_component: RangeComponent
@export var min_force := 8.0 ## much closer to the radius border
@export var max_force := 60.0 ## much closer to player
@export var curve_power := 2.0 ## bigger = pull much stronger, but only close
@export var collect_distance := 0.8 ## distance to collect the item


func _on_body_entered(body: Node3D):
	if body.is_in_group("collectible"):
		_items_in_range.append(body)

func _on_body_exited(body: Node3D):
	_items_in_range.erase(body)


func _ready() -> void:
	assert(range_component != null)

	range_component.body_entered.connect(_on_body_entered)
	range_component.body_exited.connect(_on_body_exited)

func _physics_process(delta: float) -> void:
	var destination := global_position + Vector3.UP * 1.0

	for item: Node3D in _items_in_range.duplicate():
		var to_target := destination - item.global_position
		var distance := to_target.length()

		if distance <= collect_distance:
			_items_in_range.erase(item)
			item_collected.emit(item)
			item.queue_free()

			continue
		
		var direction := to_target / distance

		# 0 = on the border, 1 = closer to player
		var closeness := 1.0 - clampf(distance / range_component.radius, 0.0, 1.0)
		var strength := lerpf(min_force, max_force, pow(closeness, curve_power))

		# ! this is for a real magnet
		# var strength := clampf(magnet_strength / maxf(dist, 0.5), min_force, max_force)

		# ! Old attraction
		# var direction := (target.global_position - global_position).normalized()
		# var force := direction * pull_force

		# apply_central_force(force)

		if item is RigidBody3D:
			item.linear_damp = 1.0
			item.apply_central_force(direction * strength * item.mass)
		elif item is CharacterBody3D:
			item.velocity = item.velocity.move_toward(
				direction * strength, max_force * delta
			)

			item.move_and_slide()
