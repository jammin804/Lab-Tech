extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.play("fade_in")
	await get_tree().create_timer(6).timeout
	animation_player.play("fade_out")
	await get_tree().create_timer(3).timeout
	LevelTransition.change_scene_to("res://scenes/main_menu.tscn")




#func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	#if anim_name == "fade_in":
		#await get_tree().create_timer(6).timeout
	#elif anim_name == "fade_out":
		#await get_tree().create_timer(3).timeout
		#get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
