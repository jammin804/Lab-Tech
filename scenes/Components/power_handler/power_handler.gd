class_name PowerHandler
extends VBoxContainer

const POWER_UI = preload("res://scenes/Components/power_handler/power_ui.gd")

@onready var powers_control: Control = $PowersControl
@onready var powers: VBoxContainer = %Powers

func _ready() -> void:
	powers.child_exiting_tree.connect(_on_powers_child_exiting_tree)

func _on_powers_child_exiting_tree(node: Node) -> void:
	return

func activate_powers() -> void:
	pass
