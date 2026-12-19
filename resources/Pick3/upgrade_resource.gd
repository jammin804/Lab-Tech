class_name UpgradeResource
extends Resource

@export var icon: Texture2D
@export var upgrade_name: String
@export var upgrade_description: String
@export var upgrade: PlayerStats.upgrades
@export var stat: float
@export var activate_passive: bool
@export var upgrade_picked: bool = false
#TODO 11/12: Add 2 more upgrades and add the functionality to queue free the selection and apply the updgrades
