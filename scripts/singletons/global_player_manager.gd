extends Node

signal stats_updated

var starting_stats_ref_path: String = "res://resources/PlayerData/starting_stats.tres"
var current_stats : PlayerStats
var current_health_cache: float = -1.0
var should_restore_player: bool = false
var active_player : Node2D
var player_position : Vector2


func _ready() -> void:
	current_stats = load(starting_stats_ref_path).duplicate()

func save_player_state(player) -> void:
	current_health_cache = player.current_health

func add_upgrade(upgrade, stats):

	match upgrade:
		PlayerManager.current_stats.upgrades.ADD_DAMAGE:
			PlayerManager.current_stats.power += stats
		PlayerManager.current_stats.upgrades.ADD_ATTACK_SPEED:
			current_stats.attackSpeedMulti += stats
		PlayerManager.current_stats.upgrades.ADD_BULLET:
			current_stats.bullets += stats
		#PlayerManager.current_stats.upgrades.:
			#current_stats.addHealth += stats
		PlayerManager.current_stats.upgrades.REDUCE_CHARGE_RATE:
			PlayerManager.current_stats.charge_rate += stats
		PlayerManager.current_stats.upgrades.ADD_SHIELD:
			PlayerManager.current_stats.shields += stats
		PlayerManager.current_stats.upgrades.NONE:
			return

#Is this a duplicate?
	#if upgrade == PlayerManager.current_stats.upgrades.ADD_DAMAGE:
		#PlayerManager.current_stats.power += stats
	#elif upgrade == current_stats.upgrades.ADD_ATTACK_SPEED:
		#current_stats.attackSpeedMulti += stats
	#elif upgrade == current_stats.upgrades.ADD_BULLET:
		#current_stats.bullets += stats
	#elif upgrade == current_stats.upgrades.ADD_HEALTH:
		#current_stats.addHealth += stats
	#elif upgrade == PlayerManager.current_stats.upgrades.REDUCE_CHARGE_RATE:
		#PlayerManager.current_stats.charge_rate += stats
	##elif upgrade

	print("Stats after upgrade ", PlayerManager.current_stats.damage_multipler)

	stats_updated.emit()
