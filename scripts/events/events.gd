extends Node

signal player_spawned(player_ref: Player)
signal enemy_hit_by_projectile(drain_amount: int)
signal wave_completed(current_wave: int)
signal boss_health_changed(new_health: int, max_health: int)
signal screen_shake_requested(intensity: float, duration: float)

signal enemy_died()
signal pause_auto_actions
signal level_complete
signal show_result_screen(enemies_killed:int, damage_done:int, damage_taken:int, money_earned:int, scraps_earned:int, cores_earned:int, success:String, grade:int)
signal talent_icon_clicked
signal bullet_fired(charge_percent)
signal blaster_fully_charged
signal charge_released
signal health_changed
signal max_health_upgraded(new_max)
signal damage_dealt(amount: int)
signal damage_taken(amount: int)
signal change_direction
signal send_kills(amount: int)
signal check_remaining
signal win_condition_fail
signal win_condition_success
signal spawn_enemy(body: Enemy)

#Scene Management
signal lab_transition_finished
signal share_current_scene_name(scene_name: String)

#Currency Mangemenet
signal update_curreny_amount(amount: int)
signal increase_currency(item_name : String, amount : int)

#Powers Interactions
signal power_enemy_killed(body: Enemy)
signal power_enemy_hurt(body: Enemy)
signal power_player_shoot(bullet: Projectile)
signal shield_added
signal shield_damaged

#Upgrade/Perk System
signal upgrade_selected(upgrade_name: String)

var target_talent_tab : int = 0
