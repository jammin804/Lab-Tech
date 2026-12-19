
extends Control


@onready var powers: VBoxContainer = $Powers


func _ready() -> void:
	#Cleares the UI if it contains ui assists already
	for power_ui: Power_UI in powers.get_children():
		power_ui.queue_free()
