extends Node

@export var pickups: Pickup

var tween: Tween

func _ready() -> void:
	launch_pickup()

func launch_pickup():
	TweenFX.point(pickups, 0.5, Vector2.UP)
