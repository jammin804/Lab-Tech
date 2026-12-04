@icon ("res://addons/at-icons/node2d/shield.svg")
class_name HurtBoxComponenet
extends Area2D

signal hit_recieved(hitbox: HitBoxComponent)

#@export var stats_component: EnemyStatsComponent
#@export var hurtbox_component: HurtBoxComponenet

@export var is_invincible: bool = false


func take_damage(hitbox: HitBoxComponent) -> void:
	if is_invincible:
		return

	hit_recieved.emit(hitbox)
