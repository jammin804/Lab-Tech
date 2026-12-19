extends PowerComponent


func enemy_death(_enemy: Enemy) -> void:
	player.current_health += 3


func enemy_damaged(_enemy: Enemy) -> void:
	player.current_health -= 1
