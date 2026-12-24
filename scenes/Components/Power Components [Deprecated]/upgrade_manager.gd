class_name UpgradeManager
extends Node

const UPGRADE_SCENE_PATHS = {
	Constants.upgrades.SHIELD : "uid://dddhtvp84a2bk",
	Constants.upgrades.ROOMBA: "",
	Constants.upgrades.DRONE: "uid://dg3lep2meldxf",
}

func add_upgrade(upgrade_type: Constants.upgrades) -> void:
	var upgrade = load(UPGRADE_SCENE_PATHS[upgrade_type]) as PackedScene
	var upgrade_scene = upgrade.instantiate()
	add_child(upgrade_scene)
	#upgrade_scene.name = str(upgrade_type)
	#print(upgrade_scene.name)


func  remove_upgrade(upgrade_type: Constants.upgrades) -> void:
	get_node(str(upgrade_type)).queue_free()
