extends Node
class_name Global

var current_wave: int = 0
var prev_wave: int = 0
var moving_to_next_wave: bool
var level: int = 1
var total_levels : int = 3

var zone: int = 1
var zones_unlocked: int = 1
var total_zones: int = 5
var money : int = 0


var can_screenshake : bool = true #When damage or upgrade is at a certian level screen shake
var enemies_killed : int = 0
var previous_killed: int = 0
var additional_enemies_to_level: int = 0
var num_kills_need : int = 350
var num_until_boss : int
var player_lives: int = 3:  # need this to be saved in the save system after update of lives
	set(value):
		player_lives = clampi(value, 0, 10)
var player_has_been_clicked : bool = false
