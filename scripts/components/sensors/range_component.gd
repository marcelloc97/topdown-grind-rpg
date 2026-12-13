@tool
class_name RangeComponent extends Area3D

var DEBUG_3D: DebugDraw3D = preload("res://addons/debug_draw/debug_draw_3d.tscn").instantiate()

var _shape: CollisionShape3D

@export var radius := 2.0:
    set(val):
        radius = val
        if _shape:
            match shape_type:
                Enums.SHAPE_TYPES.SPHERE:
                    _shape.shape = SphereShape3D.new()
                    (_shape.shape as SphereShape3D).radius = radius
                Enums.SHAPE_TYPES.CYLINDER:
                    _shape.shape = CylinderShape3D.new()
                    (_shape.shape as CylinderShape3D).radius = radius
                    (_shape.shape as CylinderShape3D).height = 1.0

@export var shape_type := Enums.SHAPE_TYPES.SPHERE
        

func _enter_tree() -> void:
    monitoring = true
    monitorable = false

    set_collision_layer_value(1, 1)
    set_collision_mask_value(1, 1)

    if not has_node("Shape"):
        var shape3d := CollisionShape3D.new()
        shape3d.name = &"Shape"

        match shape_type:
            Enums.SHAPE_TYPES.SPHERE:
                shape3d.shape = SphereShape3D.new()
                (shape3d.shape as SphereShape3D).radius = radius
            Enums.SHAPE_TYPES.CYLINDER:
                shape3d.shape = CylinderShape3D.new()
                (shape3d.shape as CylinderShape3D).radius = radius
                (shape3d.shape as CylinderShape3D).height = 1.0

        add_child(shape3d)
        add_child(DEBUG_3D)
    
    _shape = get_node("Shape")

func _process(_delta: float) -> void:
    if not _shape:
        return

    if not Engine.is_editor_hint():
        match shape_type:
            Enums.SHAPE_TYPES.CYLINDER:
                DEBUG_3D.draw_cylinder(position, Quaternion.IDENTITY, radius, 1.0)
            Enums.SHAPE_TYPES.SPHERE:
                DEBUG_3D.draw_sphere(position, Quaternion.IDENTITY, radius)


func _exit_tree() -> void:
    if has_node("Shape"):
        remove_child(_shape)
        _shape.free()

