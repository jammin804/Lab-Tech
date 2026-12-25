class_name PlayerStats
extends Resource

#TODO Help creating skill tree and have the skill tree communicate with the player stats with passives

enum Form {DEFAULT, COMBINED, AVATAR}

#TODO [URGENT] 12/6: Continue to work on getting the upgrades to fit with the player stats. Link the remaining upgrades
enum upgrades {NONE, ADD_DAMAGE, ADD_DAMAGE_MULTI, ADD_ATTACK_SPEED, ADD_BULLET, ADD_TO_BULLET, ADD_HEALTH, ADD_TO_CHARGE, REDUCE_CHARGE_RATE, ADD_SHIELD, ADD_ENEMY, ADD_ALLY}

@export var battery_tanks : int = 1 #Player Max HP
@export var battery_tank_points : int = 100 #how much health is in 1 tank
#@export var fire_rate : float
@export var elemental_resistance_amount : int #need to figure out how to set up resistance

#Multiplers
@export var damage_multipler: float  = 1.0
@export var fire_rate_multipler: float = 1.0
@export var element_override: WeaponData.Element = WeaponData.Element.DEFAULT

@export var current_weapon : WeaponData = null
@export var sfx: AudioStream = null
@export var current_form: Form = Form.DEFAULT

#Attributes
@export var player_lives: int = 3 # need this to be saved in the save system after update of lives
	#set(value):
		#player_lives = clampi(value, 0, 10)
@export var shields: int = 1
@export var super_click : bool = false #This may need to be removed
@export var auto_fire : bool = false #This may need to be removed
@export var power : int = 15
@export var rapid : int = 1 #Bullets per shot
@export var can_charge : bool = true
@export var charge_rate : float = 40.0
@export var charge_damage_multipler : float = 1.5
@export var double_down : bool = false
