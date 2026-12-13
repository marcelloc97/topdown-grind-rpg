class_name HealthComponent extends Node

var _health: float
var _can_regen: bool = false

@export var stats_component: StatsComponent

@export var max_health: float = 100
@export var regen_delay: float = 1.5


@onready var regen_timer: Timer


func _on_regen_timer_timeout():
    if _health < max_health and not _can_regen:
        _can_regen = true


func _ready():
    assert(not stats_component)
    _health = max_health

    regen_timer = Timer.new()
    regen_timer.wait_time = regen_delay
    regen_timer.one_shot = true
    regen_timer.timeout.connect(_on_regen_timer_timeout)
    add_child(regen_timer)

func _process(_delta: float):
    if _can_regen:
        add_health(stats_component.regen)

func _exit_tree():
    if not regen_timer.is_stopped():
        regen_timer.stop()
    
    remove_child(regen_timer)


# Public Functions
func add_health(amount: float):
    if _health < max_health:
        _health = amount
    
    if _health > max_health:
        _health = max_health
        _can_regen = false