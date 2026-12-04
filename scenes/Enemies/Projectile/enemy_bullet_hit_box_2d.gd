extends HitBoxComponent

@export var speed : float =  100

var direction : Vector2 = Vector2.LEFT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += direction * speed * delta
