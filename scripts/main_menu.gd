class_name MainMenu
extends Control


@export var save_component: SaveComponenet


#POLISH 11/19 [URGENT] Going to use the m6x11 need to add to all before push
@onready var settings_menu: Control = $SettingsMenu
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var continue_btn: UI_Button = %ContinueBtn
@onready var start_btn: UI_Button = %StartBtn

var lab_scene: String = "res://scenes/lab.tscn"
var level_1: String = "res://scenes/Levels/level_1.tscn"
var level_test: String = "res://scenes/Levels/playground_level.tscn"

#var player_stats: PlayerStats
#var save_data: SaveGame

func _ready() -> void:

	var tree = get_tree()
	if tree.paused == true:
		tree.paused = false

	#save_component.player_stats = PlayerStats.new()

	#if SaveLoad.has_save_file():
	if FileAccess.file_exists("user://savegame.tres"):
		continue_btn.show()
		continue_btn.pressed.connect(_on_continue_pressed)
	else:
		continue_btn.hide()

	start_btn.pressed.connect(_on_start_new_game_pressed)

	if %MainMenuBGM:
		await get_tree().create_timer(1).timeout
		%MainMenuBGM.play()

#func _save_game() -> void:
	#save_component.polsave_data.player_lives = Globals.player_lives
	#save_data.player_stats = save_component.player_stats
	#save_data.current_shot_power = PlayerManager.current_stats.power
	#save_data.current_attack_speed = PlayerManager.current_stats.fire_rate_multipler
	#save_data.current_charge_multipler= PlayerManager.current_stats.charge_damage_multipler
	#save_data.current_shields = PlayerManager.current_stats.shields
	##save_data.upgrades = upgrade_handler.get_all_upgrades() #TODO Add upgrades handler
	#save_data.levels = Globals.level
	#save_data.zones = Globals.zone
	#save_data.save_data()
#
#func _load_game() -> void:
	#save_data = SaveGame.load_data()
	#assert(save_data, "Couldn't load last save")
#
	#Globals.player_lives = save_data.player_lives
	#player_stats = save_data.player_stats
	#PlayerManager.current_stats.power = save_data.current_shot_power
	#PlayerManager.current_stats.fire_rate_multipler = save_data.current_attack_speed
	#PlayerManager.current_stats.charge_damage_multipler = save_data.current_charge_multipler
	#PlayerManager.current_stats.shields = save_data.current_shields
	#Globals.level = save_data.levels
	#Globals.zone = save_data.zones
	#upgrade_handler.add_upgrades(save_data.upgrades)  #TODO Add upgrades handler



func _on_continue_pressed() -> void:
	continue_btn.release_focus()
	save_component._load_game()
	#SaveLoad._load()
	_play_transiiton(lab_scene, "continue_blink")

func _on_start_new_game_pressed() -> void:
	start_btn.release_focus()

	save_component.save_data = SaveGame.new()
	save_component._save_game()
	#SaveLoad._reset_save_file()
	_play_transiiton(level_1, "blink")


func _play_transiiton(target_scene: String, anim_name: String) -> void:
	animation_player.play(anim_name)
	$MainMenuBGM.volume_db = -80.0
	#$MainMenmBGM.Volume = -80.0
	await get_tree().create_timer(1.0).timeout
	#if is_instance_valid($MainMenmBGM):
		#$MainMenmBGM.queue_free()
	#$MainMenmBGM.Volume
	#LevelTransition.change_scene_to(target_scene)
	LoadingSystem.load_scene(target_scene)



func _on_quit_btn_pressed() -> void:
	get_tree().quit()


func _on_settings_btn_pressed() -> void:
	animation_player.play("settings_blink")
	await get_tree().create_timer(1.0).timeout
	settings_menu.show()
	animation_player.play("RESET")



func _on_discord_pressed() -> void:
	OS.shell_open("https://jammin804.itch.io/")


func _on_itch_pressed() -> void:
	OS.shell_open("https://jammin804.itch.io/")


func _on_steam_pressed() -> void:
	OS.shell_open("https://jammin804.itch.io/")


func _on_mouse_entered() -> void:
	print("Entered")


func _on_test_btn_mouse_entered() -> void:
	print("Entered")
