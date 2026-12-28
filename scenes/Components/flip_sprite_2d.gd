@tool
@icon ("res://addons/at-icons/node2d/mirror_horizontally.svg")
class_name FlipSprite2D
extends Node

@export var sprite: Node2D:
	set(node2d):
		sprite = node2d
		update_configuration_warnings()

@export var flip_h : bool = true
@export var flip_v : bool = false

func _get_configuration_warnings() -> PackedStringArray:
	if not sprite:
		return["FlipSprite2D neeeds to have a sprite target set to work"]
	elif not sprite is Sprite2D and not sprite is AnimatedSprite2D:
		return["The sprite target is neither a Sprite2D nor an AnimatedSprite2D!"]
	else:
		return[]

func flip_sprite(direction: int) -> void:
	#direction *= -1
	if flip_h:
		sprite.scale.x *= -1
		direction *= -1

	if flip_v:
		sprite.scale.y *= -1
		direction *= -1
