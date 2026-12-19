class_name GameManager
extends Node2D

#signal game_over

#TODO 12/6 work on the restart scene after game over
#TODO 12/6 [Afternoon] Link the game flow together from starting a new game to losing and to continue

@export_category("Debug Varibles")
@export var toggle_debug : bool = false

@export var save_component: SaveComponenet

@export_category("Energy Resource")
@export var current_energy: int
@export var max_energy: int

@export_category("Menu UI Components")
@export var pause_menu: PauseMenu
@export var settings_menu: Settings

@export_category("Levels")
@export var zones : Array[Zones] = [null]
@export var levels : Array[String] = []

var zone_info : Zones
var zone_index : int = 0

var is_option_menu_open : bool = false
var main_menu: String = "res://scenes/main_menu.tscn"
var level_1: String #"uid://bdpj78s126rdu"
var level: String
var is_new_zone: bool = false
var is_game_over: bool = false


@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var resource_numbers: Label = %ResourceNumbers
@onready var player: Player = %Player

# Scenes
@onready var upgrade_screen: Control = %UpgradeScreen

#UI
@onready var end_level_pop_up: CanvasLayer = %EndLevelPopUp
@onready var skill_tree: Control = %SkillTree
@onready var talent_menu_manager: TalentMenuManager = %TalentMenuManager
@onready var upgrade_selection_menu: UpgradeSelectionMenu = %UpgradeSelectionMenu

@onready var lab_gui: LabGui = %LabGui
@onready var zone_complete: ZoneComplete = %ZoneComplete
@onready var game_over: GameOver = %GameOver


@onready var resume_btn: UI_Button = %ResumeBtn
@onready var options_btn: UI_Button = %OptionsBtn
@onready var quit_btn: UI_Button = %QuitBtn
@onready var lab_bgm: AudioStreamPlayer2D = %LabBGM



func _ready() -> void:
	print("Num of enemies killed ", Globals.enemies_killed)
	if Engine.time_scale < 1.0:
		Engine.time_scale = 1.0

	var tree = get_tree()
	if tree.paused == true:
		tree.paused = false
	animation_player.play("scale_squish")

	hide_menu()

	#Initializing signals
	pause_menu.resume_game.connect(_on_resume_btn_pressed)
	pause_menu.open_options.connect(_on_options_btn_pressed)
	pause_menu.exit_to_title.connect(_on_quit_btn_pressed)
	settings_menu.back_button_pressed.connect(_on_back_btn_pressed)
	zone_complete.go_to_next_stage.connect(_on_next_zone_btn_pressed)
	zone_complete.open_upgrade_screen.connect(_on_zone_upgrade_btn_pressed)
	lab_gui.game_over.connect(_on_lab_gui_game_over)
	lab_gui.check_wave.connect(_on_lab_load)
	game_over.reset_zone.connect(_reset_zone)



	LevelTransition.scene_loading_finished.connect(_on_scene_loading_finished)
	#Events.return_from_level.connect(_update_wave_info)

	zone_index = Globals.zone - 1

	level = levels[zone_index]

	zone_info = zones[zone_index]

	lab_gui.initialize(zone_info.zone_name, zone_info.zone_requirement, Globals.prev_wave, is_new_zone)

func update_energy() -> void:
	if current_energy < max_energy:
		current_energy += 1
	else:
		current_energy = max_energy
	resource_numbers.text = str(current_energy) + "/ " + str(max_energy)


func level_up():
	Globals.zone += 1
	zone_index = Globals.zone - 1
	Globals.previous_killed = 0

func get_new_level() -> String:
	return levels[zone_index]


func hide_menu() -> void:
	if settings_menu == null:
		return
	settings_menu.hide()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and is_game_over == false:
		if is_option_menu_open:
			settings_menu.visible = false
			is_option_menu_open = false

		toggle_pause()

func toggle_pause() -> void:
	var tree = get_tree()
	pause_menu.visible = !tree.paused

	tree.paused = !tree.paused
	pause_menu.visible = tree.paused


func _on_battle_btn_pressed() -> void:
	#TODO [For Level Increment Branch] 11/13 Make sure this goes to the proper zone and sub level
	save_component.save_data = SaveGame.new()
	save_component._save_game()
	LevelTransition.change_scene_to(level)

#region Settins and UI signals
func _on_pause_btn_pressed() -> void:
	toggle_pause()

func _on_back_btn_pressed() -> void:
	settings_menu.visible = false
	pause_menu.show()

func _on_resume_btn_pressed() -> void:
	toggle_pause()

func _on_quit_btn_pressed() -> void:
	LevelTransition.change_scene_to(main_menu)

func _on_options_btn_pressed() -> void:
	is_option_menu_open = true
	settings_menu.visible = true
	pause_menu.hide()

#endregion

func _on_upgrades_btn_pressed() -> void:
	open_upgrade_shop()

func _on_scene_loading_finished() -> void:

	#TODO 11/13 Make sure the set wave doesn't run if its supposed to be a game over
	_is_wave_set()
	lab_gui.update_progress_bar(Globals.previous_killed, Globals.enemies_killed)

	Globals.previous_killed = Globals.enemies_killed
	Globals.prev_wave = Globals.current_wave
	_update_wave_info()


func _on_test_button_pressed() -> void:
	LevelTransition.change_scene_to("res://scenes/Playground Scenes/playground2.tscn")


func _on_lab_gui_zone_completed() -> void:
	print("Current Zone " + zones[zone_index].zone_name +  " & Level " + level)
	print("Next Zone " + zones[zone_index].zone_name + "& Level " + level)

	level_up()
	zone_complete.show()

func _on_next_zone_btn_pressed() -> void:
	#TODO 11/12 [For Level Increment Branch] make sure the zone index and incrementing and the level change follows
	reset_zone_information()

	LevelTransition.change_scene_to(levels[zone_index])

func _on_zone_upgrade_btn_pressed() -> void:
	open_upgrade_shop()


func open_upgrade_shop():
	#upgrade_selection_menu.show() #TODO [DO NOT DELETE] this will be the new system in the future
	talent_menu_manager.show()


func check_zone_index():
	if zone_index == null:
		zone_index = 0


func _is_wave_set():
	if Globals.current_wave == 0 and !is_game_over:
		Globals.current_wave = zone_info.waves_left_to_complete_goal
		Globals.prev_wave = Globals.current_wave


func _on_lab_gui_game_over() -> void:
	is_game_over = true
	print("GAMEOVER from Lab")

	lab_bgm.stop()
	game_over.show()

func _reset_zone() -> void:
	reset_zone_information()
	LevelTransition.change_scene_to("res://scenes/lab.tscn")


func reset_zone_information():
	Globals.enemies_killed = 0
	Globals.previous_killed = 0
	Globals.current_wave = zones[zone_index].waves_left_to_complete_goal


func _update_wave_info() -> void:
	lab_gui.update_wave_label(Globals.current_wave)


func _on_lab_load() -> void:
	if Globals.current_wave == 0:
		Globals.current_wave = zones[zone_index].waves_left_to_complete_goal
		print(Globals.current_wave)
