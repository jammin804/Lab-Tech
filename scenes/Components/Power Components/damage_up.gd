extends PowerComponent


func player_shot(_bullet: Projectile) -> void:
	_bullet.damage += 2
