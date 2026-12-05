extends Node2D

@export var projectile_scene: PackedScene

var one_shot = false

@onready var enemy_projectile_hurtbox: HurtBoxComponenet = $EnemyProjectile/HurtBoxComponenet
@onready var marker_2d: Marker2D = $Marker2D

func _ready() -> void:
	$FireButton.pressed.connect(_spawn_projectile)
	enemy_projectile_hurtbox.hit_recieved.connect(_on_enemy_hit.bind($EnemyProjectile))

func _spawn_projectile() -> void:
	var new_projectile : HitBoxComponent = projectile_scene.instantiate()
	add_child(new_projectile)
	new_projectile.one_shot = one_shot
	new_projectile.global_position = marker_2d.global_position


func _on_enemy_hit(_hitbox: HitBoxComponent, enemy: Node2D) -> void:
	enemy.modulate = Color.RED
	enemy.remove_block()
	await get_tree().create_timer(1).timeout
	if enemy != null:
		enemy.modulate = Color.WHITE
