@icon ("res://addons/at-icons/node2d/shield.svg")
class_name ShieldComponent
extends Node2D

var shield_amount := 0

func _ready() -> void:
	shield_amount = PlayerManager.current_stats.shields
	check_shields()
	Events.shield_added.connect(on_shield_added)
	Events.shield_damaged.connect(_on_shield_damaged)
	#Events.


func check_shields() -> void:
	#shield_amount = PlayerManager.current_stats.shields
	print("Current shiled amount %d" %shield_amount)
	if shield_amount > 0:
		visible = true
	else:
		visible = false


func _on_shield_damaged() -> void:
	shield_amount -= 1
	check_shields()


func on_shield_added() -> void:
	shield_amount += 1
	check_shields()
