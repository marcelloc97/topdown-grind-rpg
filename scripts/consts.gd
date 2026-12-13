class_name Consts extends Node 

const SCENE_GROUPS = {
	"Enemy": "enemy",
	"Player": "player",
	"DeathArea": "death_area",
	"Hurtbox": "hurtbox",
	"Hitbox": "hitbox",
	"Breakable": "breakable",
	"Exit": "exit"
}

const COLLISION_LAYERS = {
	"Player": {
		"bit": 0,
		"value": 1
	},
	
	"Enemies": {
		"bit": 1,
		"value": 2
	},
	
	"Environment": {
		"bit": 2,
		"value": 4
	},
	
	"Hazard": {
		"bit": 3,
		"value": 8
	},
	
	"Interactable": {
		"bit": 4,
		"value": 16
	}
}

const CORE_SCENE_NAMES = {
	"MainMenu": "main_menu",
	"Game": "game"
}

const WINDOW_MODE_IDS = {
	"Window": 0,
	"Borderless": 3,
	"Fullscreen": 4
}

const CONFIG_FILE_PATH = "user://config.cfg"
const MIN_GENERATION = 1
const MAX_GENERATION = 16

enum GameStates {
	IN_MENU = 0,
	PLAYING = 1
}

enum HurtStages {
	NONE = -1,
	HEALTHY = 1,
	WELL_HURT = 2,
	SEVERE_WOUNDS = 3
}

#define key_array: Array[Key]

static var CHEAT_SEQUENCES: Dictionary[String, PackedInt32Array] = {
	"DEBUG": [KEY_ALT, KEY_D, KEY_E, KEY_B, KEY_U, KEY_G],
	"NO_DAMAGE": [KEY_N, KEY_D, KEY_M, KEY_G]
}

## Hit Stops mappings for frame freezing in game.
## First position is relative to time scale and the second for duration.
static var HIT_STOPS := {
	"light": {
		"time_scale": 0.03,
		"duration": 0.3
	},
	"medium": {
		"time_scale": 0.03,
		"duration": 0.6
	},
	"heavy": {
		"time_scale": 0.03,
		"duration": 1.0
	},
}

enum SPECIES {
	NONE = -1,
	GROBLIK = 0,
	YORAI = 1 # player species
}


# Config
# WindowMode=4 is equals to DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
const CONFIG_MODEL = """
[Video]
WindowSize=Vector2(640,480)
WindowPosition=Vector2(5,30)
WindowMode=4
VSync=false

[Audio]
Master=0.5
BGM=1.0
SFX=1.0
UI=1.0
"""
