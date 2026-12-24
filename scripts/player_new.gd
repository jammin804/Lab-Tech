class_name PlayerNew
extends CharacterBody2D

signal health_changed

@export var toggle_debug: bool = false

@export var is_magnetize : bool = false
@export var is_hovered : bool = false
@export var need_to_click_player : bool = true

var can_fire := false
var is_talent_tree_open := false
var level_damage_taken : int = 0
var level_damage_done : int = 0
var level_enemies_killed : int = 0
var level_money: int = 0
var level_scraps : int = 0
var level_cores : int = 0

var max_health : float = 100.0:
	set(value):
		max_health = clampf(value, 100.0, 300.0)
		health_changed.emit()
var current_health: float = 100.0:
	set(value):
		current_health = clampf(value, 0.0, max_health)
		health_changed.emit()

#@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var spark: Node2D = $Spark
@onready var hit_flash_anim: AnimationPlayer = $HitFlashAnim
@onready var firing_component: Firing = $FiringComponent
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var click_me: Control = $ClickMe
@onready var click_me_cursor: Sprite2D = $ClickMeCursor
#@onready var powers_holder: Node = $Powers
@onready var shield_component: ShieldComponent = $ShieldComponent
@onready var upgrade_manager: UpgradeManager = $UpgradeManager


func _ready() -> void:
	#upgrade_manager.add_upgrade(Constants.upgrades.DRONE)

	max_health = PlayerManager.current_stats.battery_tank_points

	current_health = max_health

	Events.max_health_upgraded.connect(_on_max_health_upgraded)
	Events.bullet_fired.connect(_on_bullet_fired)
	Events.enemy_died.connect(func(): level_enemies_killed += 1)
	Events.damage_dealt.connect(_on_damage_done)
	Events.increase_currency.connect(_on_currency_gained)
	Events.level_complete.connect(_on_level_complete)
	Events.player_spawned.emit(self)
	firing_component.player_clicked.connect(_on_player_clicked)

	check_if_player_has_been_clicked()

func _on_damage_done(amount: int) -> void:
	level_damage_done += amount

func _on_currency_gained(amount: int, type_title: String="money") -> void:
	if type_title == "money":
		level_money += amount
		SaveLoad.SaveFileData.money +=  amount
		print("Current Money ", level_money)

	elif type_title == "scrap":
		level_scraps += amount
		SaveLoad.SaveFileData.scrap += amount

	elif type_title == "core":
		level_cores += amount
		SaveLoad.SaveFileData.core += amount


	SaveLoad._save() #TODO Should this be done after the player leaves the level

func _on_max_health_upgraded(new_max: float) -> void:
	max_health = new_max
	current_health = max_health
	$HUD/Battery.update_hpbar_animated()

func _on_bullet_fired() -> void:
	spark.get_child(0).play("electric")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		var enemy_damage = body.explosion_damage_dealt

		damage_player(enemy_damage)

	if body.is_in_group("enemy_projectile"):
		damage_player(body.damage)
		print(body.damage)



func damage_player(damage_amount: int) -> void:
	if shield_component.shield_amount > 0:
		#shield_component.shield_amount -= 1
		Events.shield_damaged.emit()
		return

	level_damage_taken += damage_amount

	current_health -= damage_amount
	hit_flash_anim.play("HitFlashAnim")

	if current_health <= 0:
		die()

	print("Damage take %d"%damage_amount)
	Events.damage_taken.emit(damage_amount)

func die()-> void:
	Engine.time_scale = 0.5
	var status: String = "Failed"
	var grade: int = 0

	await get_tree().create_timer(2.0).timeout
	Events.show_result_screen.emit(level_enemies_killed, level_damage_done, level_damage_taken, level_money, status, grade)
	#level_cores TODO: Replace money with cores because it will be the main currency
	#POLISH [Polishing] Have Teleport Animation Like Megamnan
	#battery_empty.emit()
	await get_tree().create_timer(1.0).timeout



func _on_area_2d_mouse_entered() -> void:
	#TODO ADD outline around player to indicate that user is hovering on the player character
	#if need_to_click_player:
		#is_hovered = true
		#if is_hovered:
			#can_fire = true
	is_hovered = true
	print("Is hovered: ", is_hovered)

func _on_area_2d_mouse_exited() -> void:
	is_hovered = false
	print("Is hovered: ", is_hovered)



func _on_magnet_area_entered(area: Area2D) -> void:
	if area.has_method("follow") and is_magnetize == true:
		area.follow(self)



func _load_skills():
	#May remove
	print("Load Skills")
	for talent in SaveLoad.SaveFileData.unlocked_talents:
		print("Talents that need be to loaded ", talent)

func _on_firing_component_drain_battery(amount: Variant) -> void:
	current_health -= amount


func _on_level_complete() -> void:
	#die()
	Engine.time_scale = 0.5

	var status = "Success"
	#var grade = 0

	Events.show_result_screen.emit(level_enemies_killed, level_damage_done, level_damage_taken, level_money, status)


func check_if_player_has_been_clicked() -> void:
	if Globals.player_has_been_clicked == true:
		click_me.visible = false
		click_me_cursor.visible = false


func _on_player_clicked() -> void:
	check_if_player_has_been_clicked()
