extends HitBoxComponent

@export var speed : float = 750.0
var direction := Vector2.RIGHT

func _ready() -> void:
	#area_entered.connect(_print_area)
	pass


func _physics_process(delta: float) -> void:
	position += direction * speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _print_area(area: Area2D) -> void:
	print("Hit: ", area.name)
	area.take_damage()
