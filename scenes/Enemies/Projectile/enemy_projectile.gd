class_name EnemyProjectile
extends HitBoxComponent

@export var show_collision_sprite = true
@export var speed : float = 100.0

var direction : Vector2 = Vector2.LEFT
var has_collided : bool = false
var block: int = 2

@onready var bullet: Sprite2D = $Bullet
@onready var hurt_box_componenet: HurtBoxComponenet = $HurtBoxComponenet


func _ready() -> void:
	#hit.connect(remove_block)
	pass

func _physics_process(delta: float) -> void:
	if not has_collided:
		position += direction * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func remove_block()->void:

	if block > 0:
		block -= 1

	if block == 0:
		queue_free()

	print("Blocks Remaining: ", block)
