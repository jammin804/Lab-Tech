class_name SaveGame
extends Resource


const SAVE_PATH := "user://savegame.tres"

@export var player_stats: PlayerStats
@export var player_lives : int
@export var player_has_been_clicked : bool
@export var current_shot_power: int
@export var current_charge_multipler: float
@export var current_attack_speed: float
@export var current_shields: int
@export var money : int
@export var cores : int
#@export var upgrades : Array[Upgrades]
@export var current_battery_percentage: float
@export var zones: int
@export var levels: int


func save_data () -> void:
	var err := ResourceSaver.save(self, SAVE_PATH)
	assert(err == OK, "Couldn't save the game")

static func load_data() -> SaveGame:
	if FileAccess.file_exists(SAVE_PATH):
		return ResourceLoader.load(SAVE_PATH) as SaveGame

	return null

static func delete_data() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)

func has_save_file() -> bool:
	return FileAccess.file_exists(SAVE_PATH)
