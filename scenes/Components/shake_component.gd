extends Node

@export var pickups: Pickup

var tween: Tween

func _ready() -> void:
	pickups.mouse_entered.connect(_handle_on_shake)
	pickups.mouse_exited.connect(_on_mouse_exited)

func _handle_on_shake() -> void:
	pass
	#if tween: tween.kill()
#
	#tween = create_tween()
	#tween.set_trans(Tween.TRANS_SINE)
	#tween.tween_property(pickups, "scale", Vector2(1.5, 1.5), .2)



func _on_mouse_exited() -> void:
	#if tween: tween.kill()
#
	#tween = create_tween()
	#tween.set_trans(Tween.TRANS_SINE)
	#tween.tween_property(pickups, "scale", Vector2(1.0, 1.0), .2)
	pass
