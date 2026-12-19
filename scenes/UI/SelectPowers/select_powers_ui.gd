class_name SelectPowersUI
extends Control

@export var player: PackedScene
@export var power_array : Array[PowerResource]

@onready var power_select: PowerSelectCard = %PowerSelectCard
@onready var power_select_2: PowerSelectCard = %PowerSelectCard2
@onready var power_select_3: PowerSelectCard = %PowerSelectCard3


func _open() -> void:
	visible = true
	get_tree().paused = true

	power_array.shuffle()

	power_select.info = power_array[0]
	power_select_2.info = power_array[1]
	power_select_3.info = power_array[2]

	power_select.setup_done()
	power_select_2.setup_done()
	power_select_3.setup_done()



#func get_power(fname: String) -> PowerResource:
	#var power: PowerResource = load(fname)
	#return power

func add_power(new_power: PackedScene) -> void:
	var power: PowerComponent = new_power.instantiate()
	#power.player = player
	#player.power_holder.add_child(power)


func _on_upgrade_playground_open_select_power_screen() -> void: #REMOVE ONCE REAL IMPLEMENTATION IS ADDED
	_open()
