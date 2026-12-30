extends Control

signal open_select_power_screen

@export var player: PlayerNew
@onready var result_screen_new: ResultScreenNew = $ResultScreenNew


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed && event.keycode == KEY_SPACE:
			print(player.firing_component.bullet_strength)


func _on_result_btn_pressed() -> void:
	print("Emit signal for result screen to open")
	result_screen_new.show()
	result_screen_new.setup(100, 1000, 0, 2000)
