class_name PowerComponent
extends Node

@export var player: PlayerNew

func _ready() -> void:
	Events.power_enemy_killed.connect(enemy_death)
	Events.power_player_shoot.connect(player_shot)
	Events.power_player_shoot.connect(enemy_damaged)

	if player:
		init_power()
	else:
		printerr("ERROR: No player")



func init_power():
	return

func enemy_death(_enemy: Enemy) -> void:
	return

func player_shot(_bullet: Projectile) -> void:
	return

func enemy_damaged(_enemy: Enemy) -> void:
	return
