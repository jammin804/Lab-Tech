class_name HurtBoxComponenet
extends Area2D


@export var stats_component: EnemyStatsComponent
@export var hurtbox_component: HurtBoxComponenet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hurtbox_component.damage.connect(take_damage)



func take_damage() -> void:
	return
