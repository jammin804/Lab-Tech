@icon ("res://addons/at-icons/node/floppy_disk.svg")
class_name SaveComponenet
extends Node


var save_data: SaveGame
var player_stats: PlayerStats

func _ready() -> void:
	player_stats = PlayerStats.new()
	save_data = SaveGame.new()

func _save_game() -> void:
	save_data.player_lives = Globals.player_lives
	save_data.player_stats = player_stats
	save_data.current_shot_power = PlayerManager.current_stats.power
	save_data.current_attack_speed = PlayerManager.current_stats.fire_rate_multipler
	save_data.current_charge_multipler= PlayerManager.current_stats.charge_damage_multipler
	save_data.current_shields = PlayerManager.current_stats.shields
	#save_data.upgrades = upgrade_handler.get_all_upgrades() #TODO Add upgrades handler
	save_data.levels = Globals.level
	save_data.zones = Globals.zone
	save_data.money = Globals.money

	#tutorial info
	save_data.player_has_been_clicked = Globals.player_has_been_clicked
	save_data.save_data()


func _load_game() -> void:
	save_data = SaveGame.load_data()
	assert(save_data, "Couldn't load last save")

	Globals.player_lives = save_data.player_lives
	player_stats = save_data.player_stats
	PlayerManager.current_stats.power = save_data.current_shot_power
	PlayerManager.current_stats.fire_rate_multipler = save_data.current_attack_speed
	PlayerManager.current_stats.charge_damage_multipler = save_data.current_charge_multipler
	PlayerManager.current_stats.shields = save_data.current_shields
	Globals.level = save_data.levels
	Globals.zone = save_data.zones
	Globals.money = save_data.money
	#upgrade_handler.add_upgrades(save_data.upgrades)  #TODO Add upgrades handler

	#tutorial info
	Globals.player_has_been_clicked = save_data.player_has_been_clicked
