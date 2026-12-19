@icon ("res://addons/at-icons/control/coin.svg")
class_name MoneyComponent
extends Control

#@export var testing :bool

var money: int = 0
var starting_money: int

@onready var label: Label = $Label
@onready var visibility_timer: Timer = $VisibilityTimer

func _ready() -> void:

	starting_money = money
	money = Globals.money

	if visible == true:
		visible = false
	Events.increase_currency.connect(_on_increase_currency)


func _process(_delta: float) -> void:
	pass

func _on_increase_currency(amount: int) -> void:
	#POLISH Add a move to number to animation for this
	money += amount
	visible = true
	var tween = create_tween()
	tween.tween_method(roll_up_number, starting_money, money, 1.0)
	#var tween = create_tween()
	#tween.tween_method(roll_up_number, 0, 10, 5.0)
	starting_money = money
	visibility_timer.start()

func _on_visibility_timer_timeout() -> void:
	print("Timer Finished")
	visible = false

func roll_up_number(value:int):
	label.text = "%d/99"%value
