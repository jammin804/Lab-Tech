@icon ("res://addons/at-icons/node2d/rabbit.svg")
class_name RoombaComponent
extends Node2D

var lanes: Array[Node]
const SPEED : int = 100

var dir : int = 1


func _ready() -> void:
	lanes = get_tree().get_nodes_in_group("lanes")
	if lanes == null:
		return

	choose_lane()

func _process(delta: float) -> void:
	global_position.x += SPEED * delta * dir

func choose_lane():
	var lane_position = lanes.pick_random().global_position
	global_position = lane_position
	global_position.y += 10
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	dir *= -1
	scale.x *= -1



func _on_body_entered(body: Node2D) -> void:
	print(body)

func _on_area_entered(area: Area2D) -> void:
	#var script: Script = area.get_script()
	if area.is_in_group("pickup"):
		#print("This %s is a pickup not an enemy"% area.name)
		var pickup : Pickup = area
		pickup.collect_money()
