class_name PowerSelectCard
extends Panel

@export var info: PowerResource
@export var select_screen: SelectPowersUI

var animation_tween: Tween
var hover_scale: Vector2 = Vector2(1.1, 1.1)
var hover_animation_length: float = 0.1
var un_hover_animation_length: float = 0.1

@onready var upgrade_name_label: Label = %UpgradeNameLabel
@onready var upgrade_icon: TextureRect = %UpgradeIcon
@onready var upgrade_description_label: Label = %UpgradeDescriptionLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pivot_offset_ratio = Vector2.ONE / 2.0

func _input(event: InputEvent) -> void:
	var mouse_pos = get_global_mouse_position()
	if event is InputEventMouseButton and event.button_index == 1 and event.is_pressed():
			if get_global_rect().has_point(mouse_pos):
				add_powers()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func setup_done() -> void:
	upgrade_name_label.text = info.title
	upgrade_description_label.text = info.description


func _on_mouse_entered() -> void:
	if animation_tween:
		animation_tween.kill()

	animation_tween = create_tween().set_trans(Tween.TRANS_SINE)
	animation_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	animation_tween.tween_property(self, "scale", hover_scale, hover_animation_length)

func _on_mouse_exited() -> void:
	if animation_tween:
		animation_tween.kill()

	animation_tween = create_tween().set_trans(Tween.TRANS_SINE)
	animation_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	animation_tween.tween_property(self, "scale", Vector2.ONE, un_hover_animation_length)


func add_powers():
	select_screen.add_power(info.power)
	select_screen._on_button_pressed()
