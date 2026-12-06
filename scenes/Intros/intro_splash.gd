extends Node2D

var was_skip_pressed : bool = false
var allowed_to_skip : bool = false

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.play("fade_in")
	await get_tree().create_timer(4).timeout
	allowed_to_skip = true
	animation_player.play("fade_out")
	await get_tree().create_timer(2).timeout
	LevelTransition.change_scene_to("res://scenes/main_menu.tscn")

func _process(_delta: float) -> void:
	if was_skip_pressed == false and allowed_to_skip == true:
		if Input.is_action_just_pressed("left_click") or Input.is_action_just_pressed("ui_accept"):
			was_skip_pressed = true
			LevelTransition.change_scene_to("res://scenes/main_menu.tscn")
