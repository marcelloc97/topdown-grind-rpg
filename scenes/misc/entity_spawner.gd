extends Marker3D

var _on_cooldown := false
var _entity_index := -1
var _entity_spawn_config_original: Dictionary[PackedScene, EntitySpawnConfig]


@export var entities_to_spawn_test: Dictionary[PackedScene, EntitySpawnConfig]

# @export var entities_to_spawn: Array[PackedScene] = []:
# 	set(value):
# 		var val = value

# 		for v in val:
# 			if v is PackedScene:
# 				var state = v.get_state()
# 				if state.get_node_type(0) != "CharacterBody3D":
# 					push_error("The scene must have a CharacterBody3D as root node.")
# 					val.erase(v)
		
# 		entities_to_spawn = val

@export var spawn_mode := Enums.ENTITY_SPAWN_MODES.ALL
@export var one_shot_at_start := true
@export var max_spawn_allowed := 10
@export var max_spawn_until_recharge := 30
@export var recharge_cooldown := 3600.0 # in seconds
@export var spawn_rate := 10.0 # in seconds
@export var snap_to_floor := true
@export var spawn_y_offset := 2.0
@export var min_distance_between_entities := 1.5
@export_flags_3d_physics var environment_mask := 2

@onready var spawn_timer: Timer = $Timers/SpawnCooldown
@onready var recharge_timer: Timer = $Timers/RechargeCooldown
@onready var spawn_range: RangeComponent = $SpawnRange
@onready var entities: Node3D = %Entities


func _on_spawn_timeout():
	if spawn_timer.wait_time == 0.1:
		spawn_timer.wait_time = spawn_rate

	match spawn_mode:
		Enums.ENTITY_SPAWN_MODES.ALL:
			_spawn_all_entities()
		Enums.ENTITY_SPAWN_MODES.ONE_EACH:
			# _spawn_one_entity()
			_spawn_one_entity_test()

func _on_recharge_timeout():
	pass

func _on_entities_changed():
	if entities.get_child_count() < max_spawn_allowed:
		spawn_timer.start()


func _ready() -> void:
	if _process_errors():
		return
	
	_entity_spawn_config_original = entities_to_spawn_test.duplicate_deep()
	_sort_dict_by_priority()

	entities.child_order_changed.connect(_on_entities_changed)

	spawn_timer.wait_time = spawn_rate
	spawn_timer.timeout.connect(_on_spawn_timeout)

	if one_shot_at_start: _spawn_all_entities()
	else: _spawn_one_entity_test()

	recharge_timer.wait_time = recharge_cooldown
	recharge_timer.timeout.connect(_on_recharge_timeout)


func _process_errors() -> bool:
	var score := 0

	if max_spawn_allowed == 0:
		push_error("Max spawn allowed can't be zero!")
		score += 1
	
	# if entities_to_spawn.size() == 0:
	# 	push_error("No enemies to spawn!")
	# 	score += 1
	

	return score > 0

func _instantiate_entities() -> Array[CharacterBody3D]:
	var instances: Array[CharacterBody3D] = []

	# for entity in entities_to_spawn:
	# 	var et := entity.instantiate()

	# 	# TODO: construct the node's name based on entity stats/properties
	# 	# et.name = 

	# 	instances.append(et)

	return instances

func _instantiate_entity() -> CharacterBody3D:
	var instance: CharacterBody3D = null
	# var index = _entity_index if _entity_index != -1 else 0

	# instance = entities_to_spawn[index].instantiate()

	# TODO: construct the node's name based on entity stats/properties
	# instance.name = 
	# TODO: set to a random position within' RangeComponent's radius and prevent bodies overlapping
	# instance.position = 

	return instance

func _spawn_all_entities():
	pass

func _spawn_one_entity():
	# if _entity_index == -1:
	# 	# this means that is the first iteration
	# 	_entity_index = 0
	
	# if entities.get_child_count() < max_spawn_allowed:
	# 	var entity = _instantiate_entity()
	# 	entities.add_child(entity)

	# 	if _entity_index < entities_to_spawn.size() - 1:
	# 		_entity_index += 1
	# 	else:
	# 		_entity_index = 0
		
	# 	spawn_timer.start()
	pass
	
func _spawn_one_entity_test():
	if _entity_index == -1:
		# this means that is the first iteration
		_entity_index = 0
	
	if entities.get_child_count() < max_spawn_allowed:
		var config := entities_to_spawn_test.values()[_entity_index] as EntitySpawnConfig

		if config.amount_available < 1:
			if _entity_index < entities_to_spawn_test.size() - 1:
				_entity_index += 1
			else:
				_entity_index = 0
			
			spawn_timer.start(0.1)
			return
		
		# check if there's free space to spawn
		var instance_pos := _get_random_spawn_position()
		if not instance_pos.is_finite():
			spawn_timer.start(spawn_rate)
			return

		var instance: Node3D = null
		instance = entities_to_spawn_test.keys()[_entity_index].instantiate()
		
		entities.add_child(instance)
		
		instance.global_position = instance_pos

		(entities_to_spawn_test.values()[_entity_index] as EntitySpawnConfig).amount_available -= 1

		if _entity_index < entities_to_spawn_test.size() - 1:
			_entity_index += 1
		else:
			_entity_index = 0
		
		spawn_timer.start(spawn_rate)

func _sort_dict_by_priority():
	var keys := entities_to_spawn_test.keys()
	keys.sort_custom(func(a, b):
		return (
			entities_to_spawn_test[a].priority >
			entities_to_spawn_test[b].priority
		)
	)

	var sorted: Dictionary[PackedScene, EntitySpawnConfig] = {}
	for k in keys:
		sorted[k] = entities_to_spawn_test[k]
	
	entities_to_spawn_test = sorted

func _get_random_spawn_position() -> Vector3:
	var angle := randf() * TAU
	var distance := spawn_range.radius * sqrt(randf())
	var offset := Vector3(cos(angle), spawn_y_offset, sin(angle)) * distance
	var pos := _snap_to_ground(global_position + offset) if snap_to_floor else global_position + offset

	if _is_position_free(pos):
		return pos

	return Vector3.INF

func _is_position_free(pos: Vector3) -> bool:
	for entity in entities.get_children():
		if entity.global_position.distance_to(pos) < min_distance_between_entities:
			return false
	
	return true

func _snap_to_ground(pos: Vector3) -> Vector3:
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(
		pos + Vector3.UP * 50.0,
		pos + Vector3.DOWN * 50.0
	)

	query.collision_mask = environment_mask

	var hit := space.intersect_ray(query)
	return hit.position if hit else pos
