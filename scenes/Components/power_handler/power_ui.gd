class_name Power_UI
extends Control

@export var power: PowerResource : set = set_power

@onready var icon: TextureRect = $Icon

func set_power(new_power: PowerResource) -> void:
	if not is_node_ready():
		await ready

	power = new_power
	icon.texture = power.icon

func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		print("Power tooltip")
