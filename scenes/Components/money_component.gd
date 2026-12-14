class_name MoneyComponent
extends Control

@export var testing :bool

var test_money: int = 0

@onready var label: Label = $Label

func _ready() -> void:
	Events.increase_currency.connect(_on_increase_currency)


func _process(_delta: float) -> void:
	pass

func _on_increase_currency(amount: int) -> void:
	print("Cores: %d"%amount)
	label.text = "%d/99"%amount
