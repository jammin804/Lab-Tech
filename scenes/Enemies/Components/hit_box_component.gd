@icon ("res://addons/at-icons/node2d/sword.svg")
class_name HitBoxComponent
extends Area2D

signal hit(hurtbox: HurtBoxComponenet)

@export var damage : float = 1.0
@export var one_shot: bool = false

var _has_hit: bool = false

func _init() -> void:
	monitoring = true
	monitorable = false
	area_entered.connect(_on_area_entered)

func reset() -> void:
	_has_hit = false

#TODO Finish the Hit and hurtbox interaction
#func _ready() -> void:
	#area_entered.connect(on_hurtbox_entered)
#
#
#func on_hurtbox_entered(hurtbox: HurtBoxComponenet) -> void:
	#if not hurtbox is HurtBoxComponenet:
		#return
	#if hurtbox.is_invicible:
		#return
#
	#hit_hurtbox.emit()
	##hurtbox


func _on_area_entered(area: Area2D) -> void:
	if not area is not HurtBoxComponenet:
		return

	var hurtbox := area as HurtBoxComponenet
	var already_hit := one_shot and _has_hit

	if already_hit or hurtbox.is_invincible:
		return

	_has_hit = true
	hurtbox.take_damage(self)
	hit.emit(hurtbox)
