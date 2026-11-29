class_name HitBoxComponent
extends Area2D

signal hit_hurtbox(hurtbox)

@export var damage = 1.0

#TODO Finish the Hit and hurtbox interaction
func _ready() -> void:
	area_entered.connect(on_hurtbox_entered)


func on_hurtbox_entered(hurtbox: HurtBoxComponenet) -> void:
	if not hurtbox is HurtBoxComponenet:
		return
	if hurtbox.is_invicible:
		return

	hit_hurtbox.emit()
	#hurtbox
