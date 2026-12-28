extends Control

@export var upgrade_array : Array[UpgradeResource]

var can_select: bool = true

@onready var pick3_card_container: HBoxContainer = %HBoxContainer
@onready var upgrade_has_been_selected: PanelContainer = $UpgradeSelected
@onready var power_container: HBoxContainer = %PowerContainer

@onready var panel: UpgradeCard = $HBoxContainer/Panel
@onready var panel_2: UpgradeCard = $HBoxContainer/Panel2
@onready var panel_3: UpgradeCard = $HBoxContainer/Panel3

func _ready() -> void:
	#upgrade_array.shuffle() Commented out for testing
	var upgrade_index = 0
	for upgrade in upgrade_array:
		if upgrade.upgrade_picked == true:
			print("This %s was already selected. Pop and move to the next array"%upgrade.upgrade_name)
			upgrade_array.pop_at(upgrade_index)
		upgrade_index += 1

	if upgrade_array.size() > 2:
		panel.upgrade_resource = upgrade_array[0]
		panel_2.upgrade_resource = upgrade_array[1]
		panel_3.upgrade_resource = upgrade_array[2]

		panel.setup()
		panel_2.setup()
		panel_3.setup()
	elif upgrade_array.size() > 1:
		panel.upgrade_resource = upgrade_array[0]
		panel_2.upgrade_resource = upgrade_array[1]

		panel.setup()
		panel_2.setup()

	else:
		panel.upgrade_resource = upgrade_array[0]
		panel.setup()


	for node:UpgradeCard in pick3_card_container.get_children():
		node.upgrade_selected.connect(_on_upgrade_selected)

func _input(event: InputEvent) -> void:
	var mouse_pos = get_global_mouse_position()
	if event is InputEventMouseButton and event.button_index == 1 and event.is_pressed() and can_select:
		for node:UpgradeCard in pick3_card_container.get_children():
			if node.get_global_rect().has_point(mouse_pos):
				node.apply_upgrade()


func _on_upgrade_selected() -> void:
	pick3_card_container.hide()
	can_select = false
	#upgrade_has_been_selected.show()
