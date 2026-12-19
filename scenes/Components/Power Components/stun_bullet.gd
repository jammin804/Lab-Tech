extends PowerComponent


func enemy_damaged(_enemy: Enemy) -> void:
	var orginal_speed = _enemy.current_data.move_speed
	_enemy.current_data.move_speed = 0
	await get_tree().create_timer(1).timeout
	_enemy.current_data.move_speed = orginal_speed
