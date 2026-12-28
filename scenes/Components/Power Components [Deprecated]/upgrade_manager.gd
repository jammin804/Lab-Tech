class_name UpgradeManager
extends Node

const UPGRADE_SCENE_PATHS = {
	Constants.upgrades.SHIELD : "uid://dddhtvp84a2bk",
	Constants.upgrades.ROOMBA: "uid://dakmsabhnk6qv",
	Constants.upgrades.DRONE: "uid://dg3lep2meldxf",
}

func _ready() -> void:
	Events.upgrade_selected.connect(_on_upgrade_selected)

func add_upgrade(upgrade_type: Constants.upgrades) -> void:
	var upgrade = load(UPGRADE_SCENE_PATHS[upgrade_type]) as PackedScene
	var upgrade_scene = upgrade.instantiate()
	add_child(upgrade_scene)
	#upgrade_scene.name = str(upgrade_type)
	#print(upgrade_scene.name)


func  remove_upgrade(upgrade_type: Constants.upgrades) -> void:
	get_node(str(upgrade_type)).queue_free()


func _on_upgrade_selected(upgrade_name: String) -> void:
	if upgrade_name == "Shield":
		add_upgrade(Constants.upgrades.SHIELD)
		print("Add the shield component")
	if upgrade_name == "Drone":
		add_upgrade(Constants.upgrades.DRONE)
		print("Add the drone component")
	if upgrade_name == "Roomba":
		add_upgrade(Constants.upgrades.ROOMBA)
		print("Add the roomba component")
