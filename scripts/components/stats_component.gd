@tool
class_name StatsComponent extends Node

# * Health stats
var health: float = 25.0

# flat; on certain amount, become 10% more frequent
var regen: float = 0.0
var life_steal_chance: float = 0.0 # percentage
var life_steal_amount: float = 0.0 # flat

# * Other stats
var speed: float = 1.0 # flat
var block_chance: float = 0.0 # percentage
var block_amount: float = 0.0 # flat
var evade_chance: float = 0.0 # percentage
var crit_chance: float = 0.0 # percentage
var crit_damage: float = 0.0 # flat

# * Physical Defense stats
var base_physical_defense: float = 0.0 # flat
var slash_physical_defense: float = 0.0 # flat
var pierce_physical_defense: float = 0.0 # flat
var blunt_physical_defense: float = 0.0 # flat

# * Physical Damage stats
var base_physical_damage: float = 1.0 # flat
var slash_damage: float = 0.0 # flat
var pierce_damage: float = 0.0 # flat
var blunt_damage: float = 0.0 # flat

# * Magical Defense stats
var base_magic_defense: float = 0.0 # flat
var elemental_magic_defense: float = 0.0 # flat

# * Magical Damage stats
var base_magic_damage: float = 0.0 # flat
var elemental_damage: float = 0.0 # flat


"""TODO: add stat modifiers
    Stat modifies must change a stat/tons of stats by using/equipping
    an item (armor, shield, weapons, trinkets) or by a potion or other
    buff.
"""

func _get_property_list() -> Array[Dictionary]:
    var properties := []
    
    properties.append_array(SCP.create_base_stats_properties())
    properties.append_array(SCP.create_physical_stats_properties())
    properties.append_array(SCP.create_magical_stats_properties())

    return properties
