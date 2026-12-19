extends Control

signal open_select_power_screen

@export var player: PlayerNew


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed && event.keycode == KEY_SPACE:
			print(player.firing_component.bullet_strength)


func _on_power_btn_pressed() -> void:
	print("Emit signal for power button to open")
	open_select_power_screen.emit()
