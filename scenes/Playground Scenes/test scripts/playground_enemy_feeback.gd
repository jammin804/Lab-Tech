extends Node2D

var amount : int = 0

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_money_increase_pressed() -> void:

	amount += 9
	Events.increase_currency.emit(amount)
