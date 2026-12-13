class_name Enums

enum ENTITY_STATE_MACHINE { IDLE = 1, WALKING = 2, ATTACKING = 3 }
enum DAMAGE_TYPES { PHYSICAL = 1, MAGICAL = 2 }
enum PHYSICAL_DAMAGE_TYPES { SLASH = 1, PIERCE = 2, BLUNT = 3 }
enum MAGICAL_DAMAGE_TYPES { BASIC = 1, ELEMENTAL = 2 }

enum ENTITY_SPAWN_MODES {
    ALL = 1, ## spawns all entities in the list at same time (may lag)
    ONE_EACH = 2, ## spawn only one per rate, than switch to the next
    ALL_AT_START = 3, ## spawn all after map load, then spawn one each at rate
    ONE_EACH_AT_START = 4 ## spawn one after map load, then spawn all at rate
}

enum SHAPE_TYPES { SPHERE = 1, CYLINDER = 2 }