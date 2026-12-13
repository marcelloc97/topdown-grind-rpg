class_name SCP

static func create_base_stats_properties() -> Array[Dictionary]:
    return [
        # * Category
        Utils_Editor.create_property(
            "Base Stats", TYPE_NIL,
            PROPERTY_USAGE_CATEGORY# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        # * Health Group
        Utils_Editor.create_property(
            "Health", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("health", TYPE_FLOAT),
        Utils_Editor.create_property("regen", TYPE_FLOAT),
        Utils_Editor.create_property(
            "life_steal_chance", TYPE_FLOAT,
            PROPERTY_USAGE_DEFAULT,
            PROPERTY_HINT_RANGE, "0,1"
        ),

        Utils_Editor.create_property("life_steal_amount", TYPE_FLOAT),

        # * Other Group
        Utils_Editor.create_property(
            "Other", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("speed", TYPE_FLOAT),
        Utils_Editor.create_property(
            "block_chance", TYPE_FLOAT,
            PROPERTY_USAGE_DEFAULT,
            PROPERTY_HINT_RANGE, "0,1"
        ),

        Utils_Editor.create_property("block_amount", TYPE_FLOAT),
        Utils_Editor.create_property(
            "evade_chance", TYPE_FLOAT,
            PROPERTY_USAGE_DEFAULT,
            PROPERTY_HINT_RANGE, "0,1"
        ),

        Utils_Editor.create_property(
            "crit_chance", TYPE_FLOAT,
            PROPERTY_USAGE_DEFAULT,
            PROPERTY_HINT_RANGE, "0,1"
        ),

        Utils_Editor.create_property("crit_damage", TYPE_FLOAT),
    ]

static func create_physical_stats_properties() -> Array[Dictionary]:
    return [
        # * Category
        Utils_Editor.create_property(
            "Physical Stats", TYPE_NIL,
            PROPERTY_USAGE_CATEGORY# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        # * Defense Group
        Utils_Editor.create_property(
            "Defense", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("base_physical_defense", TYPE_FLOAT),
        Utils_Editor.create_property("slash_physical_defense", TYPE_FLOAT),
        Utils_Editor.create_property("pierce_physical_defense", TYPE_FLOAT),
        Utils_Editor.create_property("blunt_physical_defense", TYPE_FLOAT),

        # * Damage Group
        Utils_Editor.create_property(
            "Damage", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("base_physical_damage", TYPE_FLOAT),
        Utils_Editor.create_property("slash_damage", TYPE_FLOAT),
        Utils_Editor.create_property("pierce_damage", TYPE_FLOAT),
        Utils_Editor.create_property("blunt_damage", TYPE_FLOAT),
    ]

static func create_magical_stats_properties() -> Array[Dictionary]:
    return [
        # * Category
        Utils_Editor.create_property(
            "Magical Stats", TYPE_NIL,
            PROPERTY_USAGE_CATEGORY# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        # * Defense Group
        Utils_Editor.create_property(
            "Defense", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("base_magic_defense", TYPE_FLOAT),
        Utils_Editor.create_property("elemental_magic_defense", TYPE_FLOAT),

        # * Damage Group
        Utils_Editor.create_property(
            "Damage", TYPE_NIL,
            PROPERTY_USAGE_GROUP# | PROPERTY_USAGE_SCRIPT_VARIABLE
        ),

        Utils_Editor.create_property("base_magic_damage", TYPE_FLOAT),
        Utils_Editor.create_property("elemental_damage", TYPE_FLOAT),
    ]
