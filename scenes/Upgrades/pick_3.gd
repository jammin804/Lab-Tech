class_name PickThree
extends Control

const LAB_SCENE : String = "uid://dmqv875jehqwm"

@export var upgrade_array : Array[UpgradeResource]

var can_select: bool = true
var upgrade_card: PackedScene = load("uid://bbjl6ngi80t6h")

@onready var pick3_card_container: HBoxContainer = %HBoxContainer
@onready var upgrade_has_been_selected: PanelContainer = $UpgradeSelected
@onready var power_container: HBoxContainer = %PowerContainer

#@onready var panel: UpgradeCard = $HBoxContainer/Panel
#@onready var panel_2: UpgradeCard = $HBoxContainer/Panel2
#@onready var panel_3: UpgradeCard = $HBoxContainer/Panel3

func _ready() -> void:
	#upgrade_array.shuffle() Commented out for testing

	var new_panel: UpgradeCard
	for upgrade in upgrade_array:
		new_panel = upgrade_card.instantiate()
		new_panel.upgrade_resource = upgrade
		power_container.add_child(new_panel)
		new_panel.setup()
		print(upgrade.upgrade_name)

	for node:UpgradeCard in power_container.get_children():
		node.upgrade_selected.connect(_on_upgrade_selected)

func _input(event: InputEvent) -> void:
	var mouse_pos = get_global_mouse_position()
	if event is InputEventMouseButton and event.button_index == 1 and event.is_pressed() and can_select:
		for node:UpgradeCard in power_container.get_children():
			if node.get_global_rect().has_point(mouse_pos):
				node.apply_upgrade()


func _on_upgrade_selected() -> void:
	power_container.hide()
	can_select = false
	LevelTransition.change_scene_to(LAB_SCENE)
	#upgrade_has_been_selected.show()
